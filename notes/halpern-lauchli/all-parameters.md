# No analytic family separates the added points

Let $\mathcal A$ be **any** infinite maximal almost disjoint family, let
$X=\Psi(\mathcal A)$, and let $K$ be a separable metric space. Code each
continuous map $F:X\to K$ by the sequence $(F(n))_{n\in\omega}$ on the
isolated points. The code determines $F$ because those points are dense.

**Claim.** Suppose $\mathcal F$ is a family of continuous maps whose set
of codes is analytic in $K^\omega$. There is a closed discrete set $L$
of at least $\mathfrak a$ added points on which every $F\in\mathcal F$ is
constant. The constant can depend on $F$.

Thus **no analytic family of codes separates the added points**. In
particular the set of all codes of continuous real functions on $X$ is
not analytic. For distinct members $M,N$, the characteristic function of
the clopen set $M\cup\{p_M\}$ separates $p_M$ from $p_N$. In fact even
the set of codes of clopen sets fails to be analytic. This obstruction
applies to families parametrised in a Borel way by any
standard Borel space, with Borel dependence required only on the isolated
points.

The proof of agreement uses a simpler category argument. The product
theorem adds simultaneous **uniform convergence** on a perfect rectangle
when the parameter space is a finite product of Cantor spaces. These two
conclusions can be obtained together.

## Analytic tests for splitting

Write $I$ for an ideal on $\omega$ containing the finite sets. Suppose
every decreasing sequence $R_n\in I^+$ has a pseudointersection in $I^+$,
meaning $R\setminus R_n$ is finite for each $n$. This follows from the
diagonal property in [the guide](applications.md). In the case of almost
disjoint families it is already a lemma in the proof of TBE-OP-0201.

A pattern is a pair of subsets of $\omega$. It splits $Y$ here if **both**
parts meet $Y$ infinitely. Suppose $\mathcal B$ is an analytic set of
patterns and $S\in I^+$. Assume each infinite subset of $S$ has an
infinite subset split by no member of $\mathcal B$. Then there is a
**positive** subset $R$ of $S$ split by no member of $\mathcal B$.

Here is a direct proof. If $\mathcal B$ is nonempty, let
$t\mapsto (B^0_t,B^1_t)$ be a continuous surjection onto $\mathcal B$
from Baire space. Enumerate a countable basis $(U_i)$ of that space.
Start with $R_0=S$. At step $i$, if possible take a positive subset
$R_{i+1}$ of $R_i$ split by none of the patterns from $U_i$. Otherwise
leave the set unchanged. Take a positive pseudointersection $R$ and
intersect it with $S$.

Let $Z$ be the set of parameters that split $R$. If a basic open set
$U_i$ meets $Z$, then every positive subset of $R$ is split by a parameter
in $U_i$. Indeed splitting ignores finite changes. Had the avoidance at
step $i$ succeeded, no parameter in $U_i$ could split $R$. If it failed,
intersect the proposed positive subset with $R_i$ and use that failure.

Suppose $Z$ is nonempty. For each $U_i$ meeting $Z$ and each bit $b$,
$$
  R\setminus\bigcup_{t\in U_i\cap Z} B_t^b\ \in I .
$$
Otherwise a parameter in $U_i$ splitting this difference would itself
belong to $Z$, which is impossible. Pick a sequence of points of $R$
tending to infinity, avoiding the first $n$ exceptional sets at step $n$.
Its range $Y$ meets every exceptional set finitely.

For any infinite $T\subseteq Y$, consider the nonempty Polish space
$\overline Z$. For every bit $b$ and cutoff $m$, the set
$$
  \{t\in\overline Z : \exists k\in T,\ k>m,\ k\in B_t^b\}
$$
is open by continuity. It is dense by construction, since in any basic
open set meeting $Z$ we can use any sufficiently late $k\in T$. Baire's
theorem now gives a single parameter splitting $T$. This contradicts the
hypothesis on $Y$, so $Z$ must be empty, proving the lemma.

[AnalyticTests.lean](../../lean/TopologyByExample/Theorems/ParameterizedHL/AnalyticTests.lean) checks the splitting argument
for open tests on a Polish parameter space and proves the resulting
convergence theorem for analytic sets of sequences. The Lean version
assumes the full diagonal property and uses nested basic neighbourhoods
to detect nonconvergence. The proof above explains why a positive
pseudointersection suffices.

## Applying the lemma to the space

Use the ideal of sets covered modulo finite by finitely many members of
$\mathcal A$. Choose a countable basis of $K$. For each pair $U,V$ of
basic open sets with disjoint closures and each $F\in\mathcal F$, use
the pattern
$$
  \bigl(\{n:F(n)\in U\},\{n:F(n)\in V\}\bigr).
$$
The family of patterns is analytic, by Borel imaging and countable union.
Every infinite set of indices meets some member $M\in\mathcal A$ infinitely.
The intersection is split by none of the patterns, since along $M$ all
the functions converge to their values at $p_M$.

Start in any positive reservoir $S$ and apply the lemma to obtain $R$.
Each $F\in\mathcal F$ takes the same value at all points in
$$
  L_R=\{p_M: M\in\mathcal A,\ |M\cap R|=\aleph_0\}.
$$
Otherwise two distinct values can be separated by basic open sets with
disjoint closures, producing a pattern splitting $R$. The cardinal bound
and closed discreteness follow from [the trace argument](psi-hits.md).

In fact $F(n)$ converges along $R$ to that common value for **every** $F$.
If infinitely many values stay outside a neighbourhood of that value,
choose an increasing subsequence of their indices converging in
$\Psi(\mathcal A)$ to a point of $L_R$, using maximality.
Continuity forces the corresponding values to converge in $K$ to the
common value, a contradiction. This is pointwise convergence with respect to
the functions in the family.

For Borel families indexed by a finite product of Cantor spaces, apply
[the uniform selection theorem](../../lean/TopologyByExample/Theorems/ParameterizedHL/UniformLevels.lean) starting in $R$.
On a perfect product the convergence is now uniform along a positive
$D\subseteq R$. Agreement on $L_R$ for the **entire original family**
is preserved. The same agreement result applies if there is an extra
infinite-set parameter $B$ with Borel dependence. Treat $(B,x)$ as a
single standard Borel parameter to get one set of added points for
**all** $B,x$.

Uniformity generally requires a restriction. For a binary sequence $x$
let $F_x$ be the indicator of the singleton consisting of the isolated
point at the first one in $x$, with the zero function for the all-zero
sequence. Each $F_x(n)$ is continuous in $x$. Every $F_x$ vanishes on
the added points and $F_x(n)\to 0$ pointwise, but at each $n$ the
supremum over $x$ is one. No infinite subsequence converges uniformly
over all parameters.

[AnalyticPsi.lean](../../lean/TopologyByExample/Theorems/ParameterizedHL/AnalyticPsi.lean) checks the agreement, the
nonanalyticity conclusion and the combined pointwise and uniform
convergence theorem for the Cantor product.

## What this says about the pointwise topology

In $C_p(X)$, **every family whose codes are analytic is nowhere dense**.
Indeed its closure lies in the closed hyperplane $F(p)=F(q)$ for any
distinct $p,q\in L$. This hyperplane has empty interior. Given a member
$F$, choose a clopen indicator $u$ separating the two points. The line
$t\mapsto F+tu$ is continuous and leaves the hyperplane at every nonzero
$t$. The same argument applies to the closed linear span of the family.

The project's particular space illustrates why the code hypothesis has
some force. Its MAD family contains the sets $M_x$ of codes of all
finite prefixes of $x$, for every binary sequence $x$. Let $u_x$ be the
indicator of $M_x\cup\{p_{M_x}\}$. At each isolated point $n$, membership
of $n$ in $M_x$ is a clopen condition on $x$. The map taking $x$ to the
code of $u_x$ is therefore continuous and injective, so these codes form
a Cantor set. In $C_p(X)$ the same functions are **closed and discrete**.
Evaluation at $p_{M_x}$ isolates $u_x$. The code map on the whole of
$C_p(X)$ is continuous and injective by density of the isolated points,
so the family is the preimage of its compact set of codes. In particular
analyticity of the codes allows a family of continuum many functions
which is discrete in the pointwise topology.

[CpMADPsi.lean](../../lean/TopologyByExample/Theorems/ParameterizedHL/CpMADPsi.lean) checks nowhere density and the closed discrete
example using the project's pointwise topology. The observation about
linear spans follows from the closed hyperplane argument above.

## The example as a pointwise function space

For the [pointwise space on the fixed Mrówka space](../../content/spaces/cp-mad-psi-space/index.md),
every countable family has countable, hence Borel and analytic, isolated-point
codes. Since the function space contains the constant zero function, nowhere
density rules out separability. The closed discrete family indexed by Cantor
space gives extent and cardinality at least the continuum and rules out the
Lindelöf property. Injectivity of the continuous code map into real sequences
bounds cardinality from above and gives countable pseudocharacter by taking
preimages of singletons. By the real pointwise tightness criterion countable
tightness would make the first power of the domain Lindelöf.
This contradicts the uncountable closed discrete set of added points.

More generally, the [pointwise space](../../content/theorems/pointwise-function-space-weight-at-most-c.md) from a space of size at most the continuum
to a target of weight at most the continuum has weight at most the continuum.
Given a base of the target, use finite lists of evaluations in members of the
base. They form a base by the definition of pointwise convergence, and at
most continuum many lists are needed. For the pointwise example this bound
combines with the countable chain condition and the closed discrete set of
size continuum to rule out normality and countable paracompactness by the
project's bounds on extent in weakly Lindelöf spaces of small weight.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
