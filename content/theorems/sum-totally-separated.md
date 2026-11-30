---
name: A disjoint sum is totally separated iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: totally-separated
status: lean
lean: TopologyByExample.totallySeparatedSpace_sum_iff
---
## Statement

$X \sqcup Y$ is [totally separated](../properties/totally-separated.md) if and only
if $X$ and $Y$ are both totally separated.

## Proof

We use the form of total separatedness by sets that are both open and closed. The
summands $X$ and $Y$ are open and closed in $X \sqcup Y$. So a subset of $X$ that
is open and closed in $X$ is open and closed in $X \sqcup Y$, and the trace on $X$
of a set open and closed in $X \sqcup Y$ is open and closed in $X$. The same holds
for $Y$.

*If $X$ and $Y$ are totally separated.* Let $a \ne b$ in $X \sqcup Y$. If both lie
in $X$, some set open and closed in $X$ contains $a$ but not $b$, and it is open
and closed in $X \sqcup Y$; likewise if both lie in $Y$. If one lies in $X$ and the
other in $Y$, the summand containing $a$ is open and closed and does not contain
$b$.

*If $X \sqcup Y$ is totally separated.* Let $x \ne x'$ in $X$. Some set $U$, open
and closed in $X \sqcup Y$, contains $x$ but not $x'$, and $U \cap X$ is open and
closed in $X$, contains $x$ but not $x'$. The same argument applies to $Y$.
$\blacksquare$
