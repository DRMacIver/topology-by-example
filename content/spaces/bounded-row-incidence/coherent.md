---
value: true
status: lean
lean: TopologyByExample.RowIncidence.Bounded.coherent
lean_proof: TopologyByExample.RowIncidence.Bounded.coherent false
---
For tests $s,t$, choose $n,m$ with $H_n(s)$ and $H_m(t)$ finite.
Then
$$
H_{\max(n,m)}(s\cup t)\subseteq H_n(s)\cup H_m(t).
$$
Thus $s\cup t$ is a test. Coherence follows from the
[binary union criterion](../../theorems/row-incidence-unions.md).
$\blacksquare$
