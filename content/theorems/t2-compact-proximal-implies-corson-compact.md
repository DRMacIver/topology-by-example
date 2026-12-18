---
name: 'Compact Hausdorff proximal spaces are Corson compact'
kind: implication
hypotheses: [t2, compact, proximal]
conclusion: corson-compact
status: lean
lean: TopologyByExample.CorsonGames.proximal
cross_ids:
  pi-base: [T000179]
---
## Statement

Every compact Hausdorff [proximal space](../properties/proximal.md) is Corson compact.

## Proof

The space $X$ is a [$W$-space](proximal-implies-w-space.md)
and hence [Fréchet–Urysohn](w-space-implies-frechet-urysohn.md).
We first extract the following property. To each pair $a,b$ of finite
sequences of the same length in $X$ we can assign an open neighbourhood
$R(a,b)$ of the diagonal in $X^2$ such that for every $A\subseteq X$
and $x,y\in\overline A$,
$$
(x,y)\in R(a,b)\text{ for all such sequences in }A
\quad\Longrightarrow\quad x=y.
$$

Fix a winning proximal strategy. After history $a$ let $D$ be the
prescribed entourage and choose an open symmetric entourage $E$ with
$E\circ E\subseteq D$. Put $R(a,b)=E$. If distinct $x,y$ satisfy
the displayed hypothesis, choose disjoint closed neighbourhoods of them.
Play points of $A$ alternately in these neighbourhoods, always in the
current $E[x]$ and also the preceding one when available. Both balls
are open and contain both $x$ and $y$, so this is possible. Consecutive
points satisfy the game rule, and $x$ belongs to every prescribed ball.
The sequence must converge, contradicting the closed neighbourhoods.

We now show that any compact Hausdorff Fréchet–Urysohn space with the
displayed property is Corson compact.

**Coordinates and retractions.** For each pair $a,b$ choose finitely
many continuous real functions such that points agreeing on them form a
pair in $R(a,b)$. This is possible by covering its compact complement by
sets $\{(x,y):f(x)\ne f(y)\}$. Let $F(A)$ collect the functions chosen
for histories in $A$. This family separates $\overline A$, is countable
for countable $A$, and is the union of the $F(T)$ over finite
$T\subseteq A$.

For each finite $T$ choose a countable $W(T)\subseteq X$ whose image
under evaluation on $F(T)$ is dense in the image of $X$. This is possible
by second countability of the countable product. Call a set $A$ closed
under these choices if $W(T)\subseteq A$ whenever $T\subseteq A$ is
finite. Every $S$ has a least such enlargement $H(S)$, obtained by
iterating the choices countably often. It has size at most
$\max(|S|,\aleph_0)$.

For $A$ closed under the choices, every $x\in X$ agrees on $F(A)$ with
a unique $r_A(x)\in\overline A$. Indeed, agreement on each $F(T)$ is
possible by compactness of the image of $\overline{W(T)}$. Compactness
then gives simultaneous agreement since finitely many $T$ can be
combined by taking their union. Uniqueness follows by separation.
Evaluation on $F(A)$ embeds $\overline A$ by compactness, so $r_A$ is
a continuous retraction. If $A\subseteq B$ are closed under the choices,
then $r_A r_B=r_A$ by uniqueness.

**Induction.** For every $S\subseteq X$ we construct a family of
continuous real functions on $X$ separating $\overline S$, with only
countably many nonzero at any given point of $\overline S$. For
countable $S$ take $F(S)$. Otherwise enumerate $S$ as
$(s_i)_{i<\kappa}$ with $\kappa=|S|$. Put
$$
Z=H(\varnothing),\qquad A_i=H(\{s_j:j\le i\}),\qquad
B_i=Z\cup\bigcup_{j<i}A_j.
$$
All these sets are closed under the choices. Each $A_i$ has cardinality
less than $\kappa$, so take a family $G_i$ for $A_i$ by induction.
Use $F(Z)$ together with all functions
$$
g\circ r_{A_i}-g\circ r_{B_i},\qquad g\in G_i.
$$

If two points of $\overline S$ agree on this family, they agree on
$F(A_i)$ for all $i$ by transfinite induction. Indeed agreement on
$F(Z)$ and earlier families $F(A_j)$ gives agreement on $F(B_i)$ by
finite dependence, hence equal $r_{B_i}$ images. The differences then
give equal $r_{A_i}$ images, proving the induction step. Since $F(S)$
is contained in the union of the $F(A_i)$, the two points coincide.

**Countable support.** Fix $x\in\overline S$. Call $i$ a change if
$r_{A_i}(x)\ne r_{B_i}(x)$. We prove by induction on $j$ that there
are only countably many changes below $j$. Approximate $r_{B_j}(x)$
by a sequence in $B_j$. For any change $i<j$, some term lies outside
$B_i$. Otherwise $r_{B_j}(x)$ belongs to $\overline{B_i}$ and both
$r_{A_i}$ and $r_{B_i}$ fix it, contradicting the change by the
composition identity. For each term outside $Z$ choose one $k<j$
with the term in $A_k$. Every change $i<j$ satisfies $i\le k$ for some such
$k$, giving the countable bound by induction. Applying the same
argument to a sequence in $S$ converging to $x$ bounds all changes.

Only changes contribute nonzero differences, and at each change only
countably many functions contribute, by the support condition for
$G_i$ at both images. This completes the induction. Taking $S=X$
gives an embedding by evaluation, since $X$ is compact Hausdorff.
$\blacksquare$
