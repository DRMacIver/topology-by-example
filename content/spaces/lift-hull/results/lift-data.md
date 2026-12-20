---
name: Retaining all hull tests on a countable set
order: 12
status: lean
lean: TopologyByExample.LiftHull.exists_lift_data
---
## Statement

Let $p$ be a free ultrafilter on the lift space containing both
$\{x:h(x)<b\}$ and the hull of some generator in the chosen family. Given $c>b$, there are
an injective sequence $(u_n)$ and a free ultrafilter $g$ on
$\mathbb N$ such that $\{n:h(u_n)<c\}\in g$ and for every generator
$A$ in the chosen family,
$$
 \{n:u_n\in H(A)\}\in g\quad\Longleftrightarrow\quad H(A)\in p.
$$

## Proof

*Reducing to countably many points.* Call a member $A$ of the chosen family active if $H(A)\in p$.
Every active level satisfies $t_A\le b$, since otherwise
[descendants](height.md) and all but finitely many primitive points
of $A$ lie above $b$. Choose a sequence of active generators cofinal
in priority. If their levels have a maximum use a generator of highest
kind there, repeated. Otherwise choose levels tending up to their
supremum. Let $S$ be the countable union of the chosen generators
themselves.

*Finite lists.* For a finite list of generators, choose one of the
cofinal generators $A$ dominating the active ones in the list. Thin
$A$ to a subset $R$ retaining $H(R)\in p$, processing the list
one generator $B$ at a time. At each stage $R$ is infinite since a
finite set has finite hull, so $R$ is a generator of unchanged priority.

If $B$ is active replace $R$ by $R\cap H(B)$. Indeed
$$
 H(R)\cap H(B)\subseteq H(R\cap H(B))\cup(B\cap D(R))
$$
by the [common descendant bound](common-descendants.md), and
$B\cap D(R)$ is finite. For inactive $B$ replace $R$ by
$R\setminus H(B)$. Its hull belongs to $p$ since
$H(R)\subseteq H(R\setminus H(B))\cup H(B)$ by the
[hull rules](common-descendants.md).

In the final infinite $R$, every point agrees with $p$ on membership
in every listed hull. All but finitely many points of $R$ are below
$c$ since $t_A\le b<c$.

*Passing to all tests.* Enumerate $S$ injectively as $(u_n)$.
For every finite list of tests and finite set of excluded indices,
choose an index outside that set giving agreement and height below
$c$. Direct the pairs of finite sets by inclusion in both coordinates
and take an ultrafilter containing every tail. Its image under the
choice of index is free, gives height below $c$ on a member and
retains each test. $\blacksquare$
