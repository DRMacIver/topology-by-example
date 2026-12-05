---
name: The puncture has no countable clopen refinement family
status: lean
lean: TopologyByExample.CompleteErdosInfinity.puncture_no_countable_clopen_pi_base
---
## Statement

For every sequence $(H_n)$ of nonempty clopen subsets of $X\setminus\{p\}$,
there is a nonempty clopen $U\subseteq X\setminus\{p\}$ such that
$H_n\not\subseteq U$ for every $n$.

## Proof

The map $F:E_d\to X\setminus\{p\}$ from the definition is a
homeomorphism. Its continuous inverse sends $(u,t)$ to $t^{-2}u$;
every point of the puncture has $t>0$. Pull back the sets $H_n$ along
this homeomorphism and use the
[clopen diagonal theorem for complete Erdős space](../../complete-erdos-space/results/no-countable-clopen-pi-base.md).
The image of the resulting nonempty clopen set has the required property.
$\blacksquare$
