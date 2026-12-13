---
value: false
status: lean
lean: TopologyByExample.SwingleMillerMainClosures.MillerNyikosCantorBlowUp.not_sequentiallyDiscreteSpace
lean_proof: TopologyByExample.SwingleMillerMainClosures.MillerNyikosCantorBlowUp.not_sequentiallyDiscreteSpace required_pos_diamond
---
Since $M$ is a connected nontrivial metrizable space, it has no isolated points. Choosing $x_0 \in M \setminus \{p\}$, there is a sequence $(x_n)$ in $M \setminus \{p\}$ with $x_n \ne x_0$ and $d(x_n, x_0) < 1/(n+1)$ for every $n \in \mathbb{N}$. Because the graph map $x \mapsto (x, g(x))$ is continuous and injective on $M \setminus \{p\}$, the sequence $(x_n, g(x_n))$ converges to $(x_0, g(x_0))$ in $X(D)$ without being eventually equal to it. Hence $X(D)$ is not sequentially discrete. $\blacksquare$
