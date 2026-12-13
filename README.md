# Cooperative task assignment with Monte Carlo tree search

[ICCAR 2020 paper](https://doi.org/10.1109/ICCAR49639.2020.9108073) · [Extended preprint](https://arxiv.org/abs/1910.12062) · [Benchmark files](prima2019/input/testcase/prima/) · [Other pathfinding experiments](https://github.com/moreda-a/multi-agent-pathfinding#related-repositories)

Several agents start on a grid with an equal number of goals. Each agent can choose any unoccupied goal. If two agents head for the same one, both may lose time. How can they divide up the goals using only what they observe about one another?

In our [ICCAR paper](https://doi.org/10.1109/ICCAR49639.2020.9108073), each agent runs its own Monte Carlo tree search. The agents choose moves using a shared objective, then observe the updated board before planning again. The Java implementation simulates these separate searches and merges the moves into a common state.

## From paper to code

| Paper | Source |
| --- | --- |
| Algorithm 1, per-agent planning and merging | [`getBestNextStateMulti`](prima2019/src/main/MonteCarloTreeSearch.java) |
| Search budget of 2,000 iterations per decision | [`getBestNextStateSingle`](prima2019/src/main/MonteCarloTreeSearch.java) |
| State updates and goal occupancy | [`PRIMA_State.java`](prima2019/src/prima/PRIMA_State.java) |
| Reward models | [`PRIMA_Value.java`](prima2019/src/prima/PRIMA_Value.java) |
| Table I, 22 grid instances | [Configuration](prima2019/input/configuration.txt) and [instance index](#instance-index) |

## Run the solver

Use a JDK and a POSIX shell. From the repository root, enter the inner `prima2019` directory so the program can read `input/configuration.txt`.

```bash
cd prima2019
mkdir -p out
javac -encoding UTF-8 -d out src/*/*.java
java -cp out main.PrimaMain
```

The default configuration runs six reward models for each of 22 instances. Start with the [single-instance check](#single-instance-check) below for a shorter run. The program prints the model number, elapsed time, score and depth for each run. The reported paper results average 20 trials per instance. A single run will vary.

## Single-instance check

From the repository root, run the following command to compile the Java sources and run all six models on the smallest grid. The script uses a temporary directory and leaves the default configuration untouched.

```bash
sh tests/smoke.sh
```

## Instance index

Table I uses compact labels. The files separate the instance number with a hyphen. For example, `MP531` is `MP53-1.txt`, a 5 × 5 grid with three agents and three goals. The first two lines give the dimensions and counts. In the grid, positive numbers identify the agents, −1 marks a goal and 0 is an empty cell.

| MP521 | [MP52-1.txt](prima2019/input/testcase/prima/MP52-1.txt) | 5 × 5 | 2 | 2 |
| MP531 | [MP53-1.txt](prima2019/input/testcase/prima/MP53-1.txt) | 5 × 5 | 3 | 3 |
| MP551 | [MP55-1.txt](prima2019/input/testcase/prima/MP55-1.txt) | 5 × 5 | 5 | 5 |
| MP821 | [MP82-1.txt](prima2019/input/testcase/prima/MP82-1.txt) | 8 × 8 | 2 | 2 |
| MP831 | [MP83-1.txt](prima2019/input/testcase/prima/MP83-1.txt) | 8 × 8 | 3 | 3 |
| MP842 | [MP84-2.txt](prima2019/input/testcase/prima/MP84-2.txt) | 8 × 8 | 4 | 4 |
| MP852 | [MP85-2.txt](prima2019/input/testcase/prima/MP85-2.txt) | 8 × 8 | 5 | 5 |
| MP881 | [MP88-1.txt](prima2019/input/testcase/prima/MP88-1.txt) | 8 × 8 | 8 | 8 |
| MP1022 | [MP102-2.txt](prima2019/input/testcase/prima/MP102-2.txt) | 10 × 10 | 2 | 2 |
| MP1032 | [MP103-2.txt](prima2019/input/testcase/prima/MP103-2.txt) | 10 × 10 | 3 | 3 |
| MP1053 | [MP105-3.txt](prima2019/input/testcase/prima/MP105-3.txt) | 10 × 10 | 5 | 5 |
| MP10103 | [MP1010-3.txt](prima2019/input/testcase/prima/MP1010-3.txt) | 10 × 10 | 10 | 10 |
| MP1523 | [MP152-3.txt](prima2019/input/testcase/prima/MP152-3.txt) | 15 × 15 | 2 | 2 |
| MP1531 | [MP153-1.txt](prima2019/input/testcase/prima/MP153-1.txt) | 15 × 15 | 3 | 3 |
| MP1551 | [MP155-1.txt](prima2019/input/testcase/prima/MP155-1.txt) | 15 × 15 | 5 | 5 |
| MP1571 | [MP157-1.txt](prima2019/input/testcase/prima/MP157-1.txt) | 15 × 15 | 7 | 7 |
| MP15152 | [MP1515-2.txt](prima2019/input/testcase/prima/MP1515-2.txt) | 15 × 15 | 15 | 15 |
| MP2021 | [MP202-1.txt](prima2019/input/testcase/prima/MP202-1.txt) | 20 × 20 | 2 | 2 |
| MP2031 | [MP203-1.txt](prima2019/input/testcase/prima/MP203-1.txt) | 20 × 20 | 3 | 3 |
| MP2052 | [MP205-2.txt](prima2019/input/testcase/prima/MP205-2.txt) | 20 × 20 | 5 | 5 |
| MP20101 | [MP2010-1.txt](prima2019/input/testcase/prima/MP2010-1.txt) | 20 × 20 | 10 | 10 |
| MP20203 | [MP2020-3.txt](prima2019/input/testcase/prima/MP2020-3.txt) | 20 × 20 | 20 | 20 |

## Related work

[The Numberlink project](https://github.com/moreda-a/numberlink-mcts) includes an earlier task-assignment prototype. [The single-grid driver](https://github.com/moreda-a/single-grid-mcts) runs one case at a time. [The pathfinding project](https://github.com/moreda-a/multi-agent-pathfinding) uses scenarios with a specified goal for each agent.

## Citation

[Decentralized Communication-less Multi-Agent Task Assignment with Cooperative Monte-Carlo Tree Search](https://doi.org/10.1109/ICCAR49639.2020.9108073). *6th International Conference on Control, Automation and Robotics*, pp. 612–616, 2020.
