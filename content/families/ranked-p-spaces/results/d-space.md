---
name: 'The D property and the support rule'
order: 11
status: lean
lean: TopologyByExample.RankedSigma.d_iff
---
## Statement

The space is a D-space if and only if the support rule is
countable.

## Proof

*From countable supports to the D property.* For an open
neighbourhood assignment on $X_c$, take the
[locally constant map](centres.md) $p$ choosing centres.
Every fibre is open and contains exactly one point of the
range. Since points are closed, the range is closed discrete.
Its assigned neighbourhoods cover $X_c$.

*From the D property to countable supports.* We rule out each
of the other three choices.

In $X_s$ or $X_\sigma$ choose an admitted label $a_x$ with $S(a_x)=x$ for
each point $x$. Assign $U_x=\{y:a_x\notin y\}$, which contains
$x$ since all labels in $x$ have rank below $r(a_x)$.

If $D$ is closed discrete then $|D|\le\mathfrak c$ by the
[extent bound](extent.md). Form a label with children
$B=\{a_x:x\in D\}$ and rank above all theirs. For any admitted
$b$, some countable test at $S(b)$ meets $D$ in at most
$S(b)$ itself. If $S(b)\in D$ add $a_{S(b)}$ to the test.
This witnesses sparsity of $B$ at $b$. The label formed is
therefore admitted, using just [one piece](pieces.md) in
$X_\sigma$. Thus $B$ is a point missing every $U_x$
for $x\in D$.

In $X_f$ simply choose any $a_x\in\Gamma\setminus x$, possible
since [there are more than $\mathfrak c$ labels](cardinals.md).
Use the same assignment. Again $|D|\le\mathfrak c$, so the
point $\{a_x:x\in D\}$ belongs to $X_f$ and misses all those
neighbourhoods. $\blacksquare$
