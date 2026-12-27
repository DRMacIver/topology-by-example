---
name: 'A slope bound for conjugate pairs'
kind: general
concerns: {properties: [locally-connected, connected]}
status: lean
lean: TopologyByExample.IsBoundedTurning.exists_conj_bound
---
## Statement

Suppose $S\subseteq\mathbb C$ has [bounded turning](bounded-turning-local.md)
and $S\cap\mathbb R\subseteq(-\infty,b]$. Then for some $D\ge1$ every
pair $z,\bar z\in S$ satisfies
$$
\operatorname{Re}z-b\le D|\operatorname{Im}z|.
$$

## Proof

For a turning constant $C$, a connected subset joining the pair can have
diameter at most $2C|\operatorname{Im}z|$. Its image under the imaginary
part is an interval containing zero. At any point of the subset on the
real axis the real part is at most $b$. The distance to $z$ is therefore
at least $\operatorname{Re}z-b$. Take $D=2C$. $\blacksquare$
