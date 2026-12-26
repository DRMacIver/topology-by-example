---
name: Branches with countable tests
status: lean
lean: TopologyByExample.ServingRationals.good
order: 1
---
## Statement

Under the [continuum hypothesis](../../../axioms/ch.md), the family
$\mathcal B$ has the three properties in the [definition](../index.md).
Distinct branches meet finitely. Each set of bounded height that is not
small is detected by a branch. For each available sequence $V$ a countable
$\mathcal T\subseteq\mathcal B$ suffices to test whether $V$ serves a
given finite family $\mathcal F\subseteq\mathcal B$. It suffices that
$V$ serve every subfamily of $\mathcal F$ contained in $\mathcal T$.

## Proof

List all subsets $K$ of $X$ and all sequences of subsets of $X$ in two
lists indexed by $\omega_1$, the first uncountable ordinal. Both lists
exist since $X$ is countably infinite and $2^{\aleph_0}=\aleph_1$.
At each stage add one branch. In the construction at this stage use
only the earlier branches in the definitions of smallness and availability.

*The cut.* If the current $K$ is unbounded in height or small, replace
it for this stage by $\{h<1\}$, which is not small by the
[interval argument](../index.md). Set
$$
r=\inf\{d\ge 0:K\cap\{h>d\}\text{ is small}\}.
$$
The set defining $r$ is nonempty since $K$ has bounded heights.
For $a<r<b$, choose $d<b$ in this set. Then $K\cap\{h>a\}$ is not
small, being all of $K$ if $a<0$. Removing the small set
$K\cap\{h>d\}$ leaves a set that is still not small. Thus one can choose
a nonzero point of $K$ with height in $(a,b)$ while avoiding any specified
finite lists of points and earlier branches. One can also choose a point
outside $K$ of height in $(r,b)$ subject to the same exclusions. Use the
interval $(d,b)$ and avoid the points and branches witnessing the smallness
of $K\cap\{h>d\}$ as well.

*Preserving coverage.* Consider all available sequences $V$ listed up to
and including this stage. For every finite family $\mathcal F$ of earlier
branches served by $V$, and every finite $P\subseteq X$, require a term
of $V$ to contain $P\cup\bigcup\mathcal F$ together with the new branch.
There are only countably many requirements because the earlier stages
form a countable set. Assign them distinct steps $n\in\mathbb N$.

At step $n$, if a requirement is assigned, choose a term $V_j$ containing
$P\cup\bigcup\mathcal F$, all the points chosen at previous steps, and
one point of height above $r$. This is possible since $V$ serves
$\mathcal F$. By availability some $b_j>r$ makes $\{h<b_j\}\setminus V_j$
small. At this and all subsequent steps insist on heights below $b_j$
and avoid the finite lists of points and branches witnessing this smallness.

*Choosing the points.* Number the earlier branches injectively by natural
numbers. At step $n$ avoid all branches numbered at most $n$ and all
previously chosen points. Impose also the restrictions from all
requirements considered through step $n$. Only finitely many restrictions
are in force, and every height cutoff is above $r$. Use the choices at
the cut to take one nonzero point of $K$ with height within $1/(n+1)$ of
$r$ and one point outside $K$ of height in $(r,r+1/(n+1))$.

These two sequences give the lower and upper parts of a branch of cut
$r$ detecting $K$. Each earlier branch meets it finitely. Every assigned
requirement holds because its chosen term contains the points from earlier
steps and all points chosen from that step onwards.

*The final family.* A bounded set that is not small for the final family
was not small when it appeared in the list, so it was detected.
For a sequence $V$ available for the final family, choose witnesses to
availability at each $x\in V_n$ for each $n$. Only countably many branches
occur in these witnesses. Choose a countable ordinal $\delta$ later than
their stages and the stage listing $V$. This is possible since a countable
union of countable ordinals is countable.

Take $\mathcal T$ to consist of the branches added before $\delta$.
If $V$ serves every subfamily of a finite $\mathcal F$ contained in
$\mathcal T$, it serves $\mathcal F\cap\mathcal T$. Add the remaining
branches of $\mathcal F$ in order of construction. At each such stage
$V$ was already available and listed, so preservation of coverage ensures
that $V$ serves the enlarged family. $\blacksquare$
