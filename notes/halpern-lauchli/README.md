# Halpern–Läuchli with an infinite-set parameter

**Status.** The finite-product theorem and the simultaneous limit lemma are
formalised in Lean. The [fixed-block counterexample](fixed-blocks.md) is
a separate informal result. The [guide to applications](applications.md)
covers the choice of levels, compact escape, pointwise function spaces
and examples of joins of ideals. It distinguishes the checked
consequences from extensions with access to future indices.

**Theorem (ZFC).** Fix a positive integer $r$ and a nonempty finite colour set $D$.
For every family of maps
$$
g(k,t,\cdot):(2^k)^r\longrightarrow D
\qquad(k\in\omega,\ t\subseteq k)
$$
there are nonempty perfect sets $P_1,\ldots,P_r\subseteq 2^\omega$, an infinite
$A\subseteq\omega$ and a single $\varepsilon\in D$ such that
$$
\forall B\in[A]^\omega\quad
\exists^\infty k\in B\quad
\forall (u_1,\ldots,u_r)\in\prod_{j=1}^r(P_j\upharpoonright k)
\quad g(k,B\cap k,u_1,\ldots,u_r)=\varepsilon .
$$
Thus even the colour is independent of $B$, and the successful levels can be
chosen from $B$ itself.

The proof uses two ordinal labels for each finite history.
The point for products is to construct **one simultaneous limit operation**.
If a string occurs in several boxes in the same coordinate, it gets the same
extension in every box. The operation also handles different ranks and different
finite sets $t$ in the same step. For example, given boxes $(s,v)$ and $(s',v)$
and two different requests, the two resulting boxes will have the form
$(\phi_1(s),\phi_2(v))$ and $(\phi_1(s'),\phi_2(v))$. The shared string $v$
has a single image, even across the two requests.

We use finite strings as conditions. All the decisions needed below persist
on whole cylinders. This lets us work in ZFC without any ultrafilter
preservation assumption, including at ordinals of uncountable cofinality.

## 1. Finite grids and compactness

Put $T=2^{<\omega}$, ordered by initial segment $\preceq$, allowing equality.
Write $[s]=\{x\in2^\omega:s\preceq x\}$ for the cylinder of $s$, and $u\preceq v$
coordinatewise for boxes $u,v\in T^d$. A refinement is a tuple
$\phi=(\phi_j)_{1\leq j\leq d}$ of functions $T\to T$ with $s\preceq\phi_j(s)$.
Write $\phi u=(\phi_j(u_j))_j$. These functions need only extend their inputs.
They compose, and a single $\phi$ acts on an entire grid.

We first prove the following two assertions for every finite $d$, starting at $0$.

**Grid assertion $G_d$.** For any $h:T^d\to D$ and $p\in T^d$, there are
$q\succeq p$ and $e\in D$ such that for every finite set $F$ of boxes extending
$q$ some refinement $\phi$ satisfies $h(\phi u)=e$ for every $u\in F$.

**Compactness assertion $K_d$.** Let $J$ be any set. Suppose
$K\subseteq D^{J\times T^d}$ is nonempty, closed in the product of finite
discrete spaces, and invariant under all substitutions
$$
H\longmapsto H^\phi,\qquad H^\phi(j,u)=H(j,\phi u).
$$
There is $H\in K$ such that, for every $j\in J$ and every $p\in T^d$, the
function $H(j,\cdot)$ is constant on all extensions of some $q\succeq p$.

**Proof that $G_d$ implies $K_d$.** Any nonempty chain of nonempty closed
invariant subsets of $K$ has nonempty intersection by compactness. Its
intersection is again closed and invariant. By Zorn's lemma take a minimal
nonempty closed invariant subset $M$ of $K$. Fix $H\in M$, $j$ and $p$.
Apply $G_d$ to $H(j,\cdot)$ below $p$, obtaining $q,e$. For every finite set
of extensions of $q$, a member $H^\phi\in M$ takes value $e$ at $j$ on that
set. By compactness,
$$
M'=\{H'\in M:\ \forall u\succeq q,\ H'(j,u)=e\}
$$
is nonempty. It is closed and invariant since $\phi u\succeq u$. Thus
$M'=M$. In particular the original $H$ works for this $j,p$. This applies to
every $j,p$ with the same $H$. $\square$

**Proof that $K_d$ implies $G_{d+1}$.** Given $h:T^d\times T\to D$ and a
starting box $(p,v)$, put $J=2^\omega$. Consider the tables
$$
H_{n,\phi}(x,u)=h(\phi u,x\upharpoonright n)
$$
for $n\in\omega$ and refinements of the first $d$ coordinates. The intersection
over $N$ of the closures of $\{H_{n,\phi}:n\geq N\}$ is nonempty by compactness,
and invariant by composition and continuity of each substitution. Choose $H$
there by $K_d$.

The cylinder $[v]$ is covered by the countably many sets
$$
X_{q,e}=\{x\in[v]:\ \forall u\succeq q,\ H(x,u)=e\}
\qquad(q\succeq p,\ e\in D).
$$
By Baire's theorem some $X_{q,e}$ is dense in a cylinder $[w]\subseteq[v]$.
Indeed, otherwise all these sets would be nowhere dense in $[v]$. No
regularity assumption on $x\mapsto H(x,u)$ is needed.

Take any finite set of boxes $(u,s)$ extending $(q,w)$. For each distinct
last-coordinate string $s$ choose one $x_s\in X_{q,e}\cap[s]$. Membership in
the above intersection of closures gives a single $n$ at least as large as all
the lengths $|s|$ and a single $\phi$ such that
$$
h(\phi u,x_s\upharpoonright n)=H(x_s,u)=e
$$
on all the specified boxes. Use $s\mapsto x_s\upharpoonright n$ in the last
coordinate and extend this assignment by the identity elsewhere. This proves
$G_{d+1}$. Since $G_0$ is immediate, both assertions follow by induction. $\square$

## 2. Simultaneous limits of decisions

A **decision** is a partial map $c:T^r\rightharpoonup D$ such that every box
has an extension where $c$ is defined, and whenever $c(u)$ is defined,
$c(v)=c(u)$ for every $v\succeq u$. Write $\mathcal C$ for the set of decisions.

**Lemma.** For any nonempty directed set $I$ there is an operation
$L:\mathcal C^I\to\mathcal C$ with the following property. Given a lower bound
$a\in I$ on the desired index and finitely many pairs $(f,u)$ with $L(f)(u)$
defined, there are **one** $i\geq a$ and **one** refinement $\phi$ satisfying
$$
f_i(\phi u)=L(f)(u)
\qquad\text{for every specified pair }(f,u).
\tag{1}
$$
The left sides in (1) are required to be defined.

**Proof.** Put $J=\mathcal C^I$. Let $K$ consist of all total tables
$H\in D^{J\times T^r}$ whose every finite restriction can be realised as
$H(f,u)=f_i(\phi u)$ for one $i$ above any prescribed bound and one refinement
$\phi$. Each requirement on a fixed finite restriction and bound is clopen,
since it specifies a set of allowed patterns on finitely many entries.

These requirements have the finite intersection property. Take a common
upper bound $i$ of the finitely many bounds and consider all the requested
entries together. Starting with the identity refinement, treat them one by
one. At $(f,u)$ extend the current images of its coordinate strings to a box
where $f_i$ is defined. Use the updated image everywhere that same input string
occurs in that coordinate. All previously decided values persist under
extension. The resulting values give a pattern on the union of the finite
restrictions, which can be filled out arbitrarily elsewhere. Compactness
therefore gives $K\ne\varnothing$.

Also $K$ is invariant. To realise $H^\psi$ on the requested entries, realise
$H$ on the entries $(f,\psi u)$ and compose the resulting refinement with
$\psi$. Apply $K_r$ and fix the resulting table $H$. Define $L(f)(u)=e$ if
$H(f,v)=e$ for all $v\succeq u$, leaving it undefined otherwise. The conclusion
of $K_r$ makes each $L(f)$ a decision. Since $L(f)(u)=H(f,u)$ wherever
defined, membership of $H$ in $K$ proves (1). $\square$

**Ultrafilter form of (1).** Given any ultrafilter $E$ on any set $I$, we
can instead require that for each finite set $F$ of decided pairs the set
$$
\{i\in I:\ \exists\phi\ \forall(f,u)\in F,\quad f_i(\phi u)=L(f)(u)\}
$$
belongs to $E$. The same $\phi$ must serve every pair on the list.

Indeed, order the finite subfamilies $a\subseteq E$ by inclusion and pick
$x_a\in\bigcap a$, taking $\bigcap\varnothing=I$. Apply (1) on this
directed set of finite subfamilies and define $L(f)$ to be the limit of
$(f_{x_a})_a$. For any $U\in E$, use the lower bound $\{U\}$ in (1).
The resulting $a$ has $x_a\in U$, so the displayed set meets every member
of $E$ and hence belongs to $E$. $\square$

This proves the limit principle with shared coordinates for decisions on
cylinders. It makes no assertion about arbitrary names evaluated on perfect-tree
conditions. The directed version (1) alone suffices below.

## 3. A common index for all the ranks

Let $\kappa=(2^{\aleph_0})^+$ and use the directed set
$$
I=\omega\times\prod_{0<\alpha<\kappa}\alpha
$$
with coordinatewise order. It is directed by taking pairwise maxima.
Write an index as $(b,\xi)$, so $\xi_\alpha<\alpha$ for all positive
$\alpha<\kappa$. Fix **one** operation $L$ from the lemma for this $I$.

For finite $t\subseteq\omega$ let $G_b^t(u)$ be defined if all tuples
$(x_1,\ldots,x_r)\in\prod_j[u_j]$ give the same value of
$$
g(b,t\cap b,x_1\upharpoonright b,\ldots,x_r\upharpoonright b),
$$
in which case it equals that value. This is a decision, since it suffices
to extend every string to length at least $b$.
Recursively define decisions for every $\alpha<\kappa$ and every finite $t$ by
$$
C_0^t=L\big((G_b^t)_{(b,\xi)\in I}\big),\qquad
C_\alpha^t=L\big((C_{\xi_\alpha}^{\,t\cup\{b\}})_{(b,\xi)\in I}\big)
\quad(\alpha>0).
\tag{2}
$$
Since $\xi_\alpha<\alpha$ this is ordinary transfinite recursion.

There are at most $2^{\aleph_0}$ possible rows $(C_\alpha^t)_t$, as both the
boxes and the finite sets $t$ form countable sets. Fix $\eta<\sigma<\kappa$
with
$$
C_\eta^t=C_\sigma^t\quad\text{for every finite }t.
\tag{3}
$$
In (1) we may always impose the bound $\xi_\alpha\geq\eta$ for all
$\alpha>\eta$ at once, by putting $\eta$ in those coordinates of the bound
and $0$ in the other ordinal coordinates.

## 4. Fusion

Choose a box on which $C_\sigma^\varnothing$ has a value $\varepsilon$.
Extend its strings to a common length. Initially each coordinate has just
this one string. After $n$ steps we have chosen $A_n=\{a_0<\cdots<a_{n-1}\}$
and in each coordinate $j$ a set $S_{j,n}$ of $2^n$ strings, all at a common
length $\ell_n$. Each $t\subseteq A_n$ has two labels
$$
\eta<\lambda(t)\leq\sigma,\qquad 0\leq\tau(t)\leq\sigma
$$
such that on **every** box $u\in\prod_j S_{j,n}$,
$$
C_{\lambda(t)}^t(u)=C_{\tau(t)}^t(u)=\varepsilon .
\tag{4}
$$
Start with both labels equal to $\sigma$ at $\varnothing$.

Split every current string into its two immediate children. Condition (4)
persists on the whole grid of children. Apply (1) to the families in (2)
for both labels of every $t\subseteq A_n$ on every box of that grid. Require
$b>\ell_n$, $b$ above $A_n$, and the ordinal lower bounds following (3).
Set $a_n=b$. Apply the single refinement $\phi$ from (1) to the children,
then extend to one common length $\ell_{n+1}>b$. These are the next sets
$S_{j,n+1}$. Older labels are retained.

For each $t\subseteq A_n$, write $t'=t\cup\{b\}$. The choice of $\phi$ gives
$C_{\xi_{\lambda(t)}}^{t'}=\varepsilon$ throughout the new grid. Put
$$
\lambda(t')=
\begin{cases}
\sigma & \text{if }\xi_{\lambda(t)}=\eta,\\
\xi_{\lambda(t)} & \text{otherwise}.
\end{cases}
$$
This works by (3) and the lower bound on $\xi$. The update of $\tau$ has two cases.

- If $\tau(t)>0$, set $\tau(t')=\xi_{\tau(t)}<\tau(t)$. Again (1) gives
  the required value on the whole new grid.
- If $\tau(t)=0$, (1) gives $G_b^t=\varepsilon$ on the whole new grid.
  Record this hit and set $\tau(t')=\lambda(t')$.

This proves (4) at the next step. Even when the two old labels coincide,
the replacement of $\eta$ by $\sigma$ applies only to the $\lambda$ label.
The $\tau$ label still decreases whenever it is positive.

Finally let $A=\bigcup_n A_n$ and
$$
P_j=\bigcap_n\bigcup_{s\in S_{j,n}}[s].
$$
Each $P_j$ is nonempty and perfect, since every string retains two incompatible
extensions and the lengths tend to infinity. Take any $B\in[A]^\omega$, with
increasing enumeration $b_0,b_1,\ldots$, and set $t_m=B\cap b_m$. At the
step choosing $b_m$, the update for $t_m$ gives the label for
$t_{m+1}=t_m\cup\{b_m\}$. Every intervening step that chooses a level
outside $B$ retains that label.
Thus $\tau(t_{m+1})<\tau(t_m)$ whenever $\tau(t_m)>0$. There must be
infinitely many $m$ with $\tau(t_m)=0$, since ordinals admit no infinite
strict descent. At each such step, take any $u_j\in P_j\upharpoonright b_m$
and choose $x_j\in P_j$ extending $u_j$. The tuple $(x_j)_j$ lies in a box
of the grid just after this step, where $G_{b_m}^{t_m}$ has value
$\varepsilon$. Thus $g(b_m,B\cap b_m,u_1,\ldots,u_r)=\varepsilon$.
$\square$

---

## Optional shortcut to the grid assertion

The proof above is self-contained apart from standard compactness, Baire
category and set theory. Readers who prefer to use the classical strong
Halpern–Läuchli theorem can obtain $G_d$ directly for $d>0$. For the
classical statement see Chris Lambie-Hanson and Andy Zucker,
[*Polish space partition principles and the Halpern–Läuchli theorem*, Theorem 2.2](https://doi.org/10.1017/jsl.2024.4).

Suppose $G_d$ fails for $h,p$. Extend the coordinates of $p$ to a common
length $m_0$ and use those extensions as roots. Given $m_i$, for each box
$q$ of nodes above the roots at length $m_i$ and each colour $e$, choose a
finite family of extensions witnessing failure for $q,e$. Pick $m_{i+1}>m_i$
larger than every string length in these finitely many witnesses. Apply
the strong theorem to the trees consisting of just the levels $m_i$, with
colouring $h$. Let $q$ be the tuple of roots of the monochromatic strong
subtrees, at some level $m_i$, and let $e$ be their colour. Every extension
of each $q_j$ at length $m_{i+1}$ is an immediate successor in the spaced
tree, so has an extension on the next level of the strong subtree. For each
distinct string in coordinate $j$ of the witness for $q,e$, first extend
it to length $m_{i+1}$, then to such a strong-subtree node, choosing once
per string. Extend this assignment by the identity elsewhere. The resulting
refinement colours the entire witness $e$, a contradiction. $\square$

## Lean correspondence

Import `TopologyByExample.Theorems.ParameterizedHL`. All the declarations
below are in the namespace `TopologyByExample.ParameterizedHL`.

* [Grid](../../lean/TopologyByExample/Theorems/ParameterizedHL/Grid.lean)
  proves `grid` and `exists_table` by the induction in Section 1. Nodes are
  cylinders ordered by inclusion, so smaller nodes are longer strings.
* [Limits](../../lean/TopologyByExample/Theorems/ParameterizedHL/Limits.lean)
  proves `exists_jointLimit` for nonempty index types with binary suprema,
  and `ultrafilter_jointLimit` for any prescribed ultrafilter. The index
  in Section 3 has pointwise suprema. The formal recursion uses all ordinals
  of the universe containing the rows. The theorem `repeat_row` uses the
  fact that those ordinals cannot inject into a type in that universe.
* [Ranks](../../lean/TopologyByExample/Theorems/ParameterizedHL/Ranks.lean)
  keeps a finite set of pairs of ranks and histories. At the restart
  threshold it retains both the lower and the higher rank. This implements
  the two labels of Section 4. The proof of `rank_zero_hits` shows that the
  least active rank along any infinite subsequence after any cutoff is zero.
* [Fusion](../../lean/TopologyByExample/Theorems/ParameterizedHL/Fusion.lean)
  allows different string lengths in each grid. The lengths tend uniformly
  to infinity, and `branches_perfect` proves nonemptiness and perfectness.
* [The main module](../../lean/TopologyByExample/Theorems/ParameterizedHL.lean)
  combines these results in `parametrized_halpern_lauchli`. The corollary
  `two_trees` takes separate arguments for the two strings.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver. The two-label recursion adapts the one-dimensional
argument supplied with the problem.
