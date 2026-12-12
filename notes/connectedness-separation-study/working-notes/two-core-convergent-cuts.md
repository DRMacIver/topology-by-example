# Countable unions and disjoint traces from converging cuts

This informal argument strengthens the second outcome of the
[common boundary test](two-core-boundary-orders.md) when its first
outcome fails. We use the family built by that recursion, including
its tests at every stage. The conclusions need more than the
finite-union statement alone. They have not been formalized in Lean.

Write $U_\xi$ for the nonempty open sets, $F_\xi$ for their
closures, $S_\xi=\partial U_\xi\subseteq A$ and
$P_\xi=B\cap U_\xi=B\cap F_\xi$. For all but countably many
$\beta<\omega_1$ there is a strictly increasing sequence of earlier
indices $\alpha_n<\beta$ with both properties below.

* The closed set
  $G=F_\beta\cup\bigcup_n F_{\alpha_n}$ is totally disconnected.
  Every nondegenerate connected subset meets $B\setminus G$
  infinitely. This gives a closed dispersion set since $B$ misses
  the boundary of $G$.
* There are disjoint clopen sets $D_n$ in $B$ contained in $P_\beta$.
  Every subunion is closed in $X$. For **every** nondegenerate
  connected $C$, either $C$ misses $U_\beta$ and all the $D_n$,
  or $C$ meets each sufficiently late $D_n$ infinitely.

Consequently the visit to $U_\beta$ can be tested on the union
of **any infinite subfamily** of these disjoint sets. If every
nondegenerate connected set meets $U_\beta$, partition the indices
into infinitely many infinite sets. The resulting unions are
pairwise disjoint closed dispersion sets contained in $B$. This
applies in particular if $X\setminus U_\beta$ is totally disconnected.

## Choosing the sequence

After choosing $F_\gamma$ at each stage $\gamma$, form a combined
Cantor embedding $f_\gamma$ of $A$ including the boundary tests for
$$
Z(H,J)=X\setminus((B\setminus H)\setminus J)
$$
for every finite union $H$ of closures with indices **at most**
$\gamma$ and finite $J\subset B$. This uses the finite-union
conclusion through that stage. Include $f_\gamma$ among the tests
at every later stage, so for $\xi>\gamma$ the compact set
$$
K(\gamma,\xi)=\overline{f_\gamma(S_\xi)}
$$
is countable.

Code both $U_\xi$ and $X\setminus F_\xi$ by lists of all basic
opens contained in them, in binary coordinates. For each countable
ordinal $\eta$, on the indices $\xi\ge\eta$ use the combined code
of these two lists and all $K(\gamma,\xi)$ for $\gamma<\eta$.
These codes lie in a second-countable space. For instance, to
specify a compact set to precision $k$ record exactly which
length-$k$ Cantor cylinders meet it.

For each $\eta$ choose countably many indices $L_\eta$ whose codes
are dense among those combined codes, by choosing representatives
from basic open sets. Take a countable limit ordinal $\delta$ such
that $L_\eta\subset\delta$ whenever $\eta<\delta$. Such a limit
is obtained by increasing a countable ordinal repeatedly past
all the chosen indices for stages up to the current ordinal and
taking the supremum.

For **each** $\beta\ge\delta$ we may therefore choose
$\alpha_n<\delta$ increasing cofinally in $\delta$ whose open-set
codes converge to those of $\beta$, and such that for each
$\gamma<\delta$ the eventually defined $K(\gamma,\alpha_n)$
converge to $K(\gamma,\beta)$. Indeed enumerate the earlier
coordinates and match successively longer finite lists to increasing
precision. At each step choose $\eta<\delta$ above the preceding
index and all the required coordinates and above the next term of
a fixed cofinal sequence. Use a representative from $L_\eta$.

## The tail boundary test

Put $H_n=\bigcup_{i\le n} F_{\alpha_i}$, and define
$$
R_n=S_\beta\cup\bigcup_{i>n} S_{\alpha_i}.
$$
The closure of $f_{\alpha_n}(R_n)$ is countable. Indeed it lies in
the union of the countably many corresponding compact sets $K$,
including their limit. This union is closed since a convergent
sequence drawing from indices tending to infinity must have its
limit in the limiting compact set. This is where convergence of
the extra coordinates matters.

By the [boundary test](two-core-boundary-orders.md#testing-small-boundaries-against-a-totally-disconnected-space),
if $V$ is a nonempty proper open part of a nondegenerate connected
$C$ with relative boundary contained in $R_n$, then
$\overline V^{\,C}$ meets $B\setminus H_n$ infinitely. Indeed it
cannot lie in $Z(H_n,J)$ for any finite $J$. These meetings are
inside $V$ since $B$ misses $R_n$. The same infinite intersection
holds for $V=C$ by the finite-union property.

## Passing to the union

Write
$$
M_n=F_\beta\cup\bigcup_{i>n}F_{\alpha_i},\qquad
W_n=U_\beta\cap\bigcap_{i>n}U_{\alpha_i}.
$$
Here $M_n$ is closed and $W_n$ is open. At a point outside
$F_\beta$ a basic neighbourhood misses all sufficiently late
closures by convergence of the exterior codes. At a point of
$U_\beta$ a basic neighbourhood is contained in all sufficiently
late open sets by convergence of the interior codes. Only finitely
many conditions remain in each case. Thus $M_n$ decreases to
$F_\beta$ and $W_n$ increases to $U_\beta$. Both boundaries lie
in $R_n$, since a boundary point of the union belongs to some
closed term but not its interior, and a boundary point of the
intersection misses some open term but belongs to its closure.

Now $G=H_n\cup M_n$ is closed with boundary in $A$. Every
nondegenerate connected $C$ has a point outside $F_\beta$ and
therefore outside some $M_n$. Apply the tail boundary test to
$C\setminus M_n$. Its infinitely many meetings with
$B\setminus H_n$ are outside $G$, proving the first assertion.

For the second take
$$
D_n=(B\cap W_n)\setminus H_n.
$$
These are clopen in $B$. A member belongs to $U_{\alpha_i}$ for
all $i>n$, so it cannot belong to a later $D_i$. The family is
locally finite in $B$. Outside $F_\beta$ all are absent, and each
point of $B\cap F_\beta$ has a neighbourhood inside some
$U_{\alpha_i}$, excluding all $D_n$ with $n\ge i$. Thus arbitrary
subunions are closed in $B$ and hence in $X$. If $C$ meets
$U_\beta$, it meets all sufficiently late $W_n$. Apply the tail
boundary test to $C\cap W_n$ to finish.

In the exceptional puncture case of the common boundary argument,
choose $U_\xi$ to be a whole side of the selected separation.
Both side closures are totally disconnected there. In particular
every nondegenerate connected $C$ meets $U_\xi$, since the
complement is the other closure plus at most countably many
points and a nonempty open subset of $C$ is uncountable. Thus in
that case failure of the first outcome forces infinitely many
disjoint closed dispersion sets in the opposite core.

## One colouring for all sufficiently late cuts

There is a further simultaneous conclusion. For some countable
ordinal $\lambda$ put $R=\bigcup_{\xi\ge\lambda}U_\xi$.
There is a continuous colouring of $B\cap R$ by the discrete
natural numbers such that whenever $V\subseteq R$ is open in $X$
with boundary contained in a **finite** union of $S_\xi$ for
$\xi\ge\lambda$, every nondegenerate connected $C$ meeting $V$
meets every colour infinitely often in $V$. In particular one
colouring works for all the late $U_\xi$ and for the open cells
inside $R$ obtained by choosing finitely many late interiors or
exteriors. Within any $P_\xi$ for $\xi\ge\lambda$ each colour
is closed in $X$.

Indeed, discard an initial segment after which every basic open
contained in any remaining $U_\xi$ is contained in unboundedly many
of them. This is possible by taking a countable bound for the
bounded sets of occurrences. Choose a strictly increasing sequence
$\nu_n$ in this tail with assigned colours $c_n$ so that every
such basic open is contained in some $U_{\nu_n}$ of each assigned
colour. Just schedule the countably many requirements. Take
$\lambda=\sup_n\nu_n$. The union of the selected opens equals
$R$, since every basic open contained in any selected open still
occurs above $\lambda$.

Give each point of $B\cap R$ the colour $c_n$ at its first visit
to $U_{\nu_n}$. This is continuous since the $P_{\nu_n}$ are
clopen in $B$. Given $x\in C\cap V$ and a desired colour, choose
$n$ of that colour with $x\in U_{\nu_n}$. The nonempty open set
$C\cap V\cap U_{\nu_n}$ has relative boundary contained in
$S_{\nu_n}$ and the finitely many late boundaries together. All
these sets simultaneously have countable image closure under the
test for the finite union of the preceding $F_{\nu_i}$ and any
finite exception $J$. This follows from the recursion and closure
under finite unions. Hence the open set meets $B$ outside those
preceding closures infinitely often by the same boundary argument
as before. All such meetings have the desired colour.

Thus for any Polish subcandidate $Y$ there is either a relatively
closed subcandidate of $Y$ missing $R$, or after at most one
puncture of $Y$ the colour classes restricted to it are pairwise
disjoint countable dispersion sets. Indeed $Y\setminus R$ is
closed in $Y$ and has at most one nondegenerate component. If
present, that component either supplies the subcandidate or has
a dispersion point to delete. Every remaining nondegenerate
connected set then meets $R$, hence some late $U_\xi$, and
therefore every colour. The classes need not be closed at points
of $B$ outside $R$. In particular under the
[finite packing bound](two-core-finite-packing.md) the relatively
closed subcandidate avoiding the whole tail always exists.

In general a connected set may miss the chosen region completely.
Also the countable-union proof uses the selected convergence and
does not give total disconnectedness for arbitrary countable unions.
The two-core question remains unresolved by this argument.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
