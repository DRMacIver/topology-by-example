---
value: false
status: lean
lean: TopologyByExample.ForbiddenTriples.special_luzin_not_omega_menger
lean_proof: TopologyByExample.ForbiddenTriples.special_luzin_not_omega_menger required_pos_ch
---
For each $n$, the sets $U_{n,k}=\{x\in L:x(n)<k\}$, with $k\in\mathbb Z$,
form an $\omega$-cover. Each is open and every finite subset of $L$
has bounded $n$th coordinates. No $U_{n,k}$ contains $L$ because the
[full sumset](results/full-sumset.md) gives two points whose $n$th
coordinates sum to $2k$.

Given finite selections at each $n$, choose $b_n\in\mathbb Z$ bounding
all the indices $k$ selected at that stage. Write $(2b_n)_n=x+y$ with
$x,y\in L$. At each $n$ at least one of $x(n)$ and $y(n)$ is at least
$b_n$. Thus no selected set contains $\{x,y\}$. $\blacksquare$
