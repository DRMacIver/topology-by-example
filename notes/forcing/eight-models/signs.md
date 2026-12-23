# Finite intersections with prescribed signs

We verify the [extra step in choosing a guide](labels.md#the-row-step-during-the-construction-of-a-guide).
Fix the good model, the step $i$, row $\alpha$ and guide. We assume
[(5)](polynomials.md#the-inequality) in the prefix. All positivity
assertions for filter construction refer to the actual universe $W_i$.

## A finite group of requests

Take finitely many of the new requests, also finitely many earlier
ones, at arbitrary parameter tuples. Put their external entries into
one tuple $x$ without repetitions. Write $N=N_i(x)$. Use the earlier
equality decisions to impose pointwise equalities for coinciding
germs, inequalities for distinct germs, and the value itself for a
constant germ. This uses only earlier requests. A constant germ has
the same label as its value. There remain
$$
 f_1(s),\ldots,f_b(s),\qquad
 R_{1,s},\ldots,R_{a,s}.
$$
The $f$ are nonconstant germs with distinct values at each remaining
$s$ and prescribed signs $\varepsilon_1,\ldots,\varepsilon_b$ for
those values. The $R$ are bounded fields of bounded degree whose
maximum absolute coefficients tend to zero modulo the earlier tests.
We want $|R_{\ell,s}(z_\alpha)|<\delta$ for all of them, taking
one rational $\delta>0$ at most the tolerances in question.

The earlier requests, maps and fields, before using the new signs,
are available in $N$, by [the calculation at a good row](labels.md).
Even the finite list of prescribed signs is available there, whatever
its source. We can impose the following restrictions while keeping
positivity.

* All the $f$ avoid any given finite set of labels from their ranges.
* Every coefficient of every $R_{\ell,s}$ has magnitude at most $1/n$,
  for any one $n>0$.

Indeed these are earlier numerical decisions. For the first use
singleton comparisons with entries of the range enumeration in $N$.
For a vertex algebra the positivity decisions transfer between $N$
and the actual universe by the [quotient lemma](extensions.md#the-quotient-at-a-completed-cut).
In the coding case we will also have the uncountable collection of
column prescriptions, handled separately below.

## Ordinary alphabets, tree levels and additional vertices

In $N$ choose successively letters $s_n$ meeting the restrictions
at $n$, with the tuples of $f$ values disjoint across $n$. At a
tree step use a common countable level and choose nodes there.
Set $P_{\ell,n}=R_{\ell,s_n}$. At a vertex step use instead a
positive piece where all the $f$ values are fixed and each field
is within $1/n$ in sup norm of a fixed finite rational polynomial
$P_{\ell,n}$. Countably many choices suffice by the common countable
support and [uniform convergence](polynomials.md#two-estimates).
One piece is positive by the $\sigma$-ideal property. It can be
chosen inside $N$ and remains positive outside, as noted above.

Let $H_n(z)$ be the indicator of the desired signs on the selected
tuple, a product of factors $(1+\varepsilon_j z_{f_j})/2$. For a
fixed $K>4/\delta^2$ consider
$$
 H_n(z)-K\sum_\ell P_{\ell,n}(z)^2.
$$
The degrees and sup norms are uniformly bounded. All coefficients of
the squares tend uniformly to zero. Indeed the coefficient maxima
of the $P_{\ell,n}$ tend to zero, so their squared $L^2$ norms tend
to zero by (7), and each coefficient of a square is bounded by its
constant. The nonconstant coefficients of $H_n$ tend to zero by
disjointness. Hence by (8) the limsup of the displayed values at
$z_\alpha$ is at least $2^{-b}$. At every sufficiently late positive
value all the requests hold, allowing for the approximation error
on a vertex piece. This proves the required positivity.

## The coding alphabet

Here we must prove largeness after any finite set of
[column prescriptions](coding.md). Include first those indexed in
$M$. The resulting set $V$ of letters satisfying the earlier demands
and the pointwise identifications is in $N$. In fact each included
index is below $\alpha$, the membership sign is fixed and its word
is in $M$. For the remaining $t$ indices we use only their *number*
in the internal constructions. The difficulty is that a color
restriction could correlate with one of their columns. We will test
the correlations with **all** sets of at most $t$ columns outside
a controlled exceptional set.

Here and below (2), (3) and (4) refer to
[the finite table estimates](coding.md#largeness). We use the words
large and positive in precisely that note's senses. The two
restrictions on the $f$ and $R$ above always leave a large set of
letters in $V$. This assertion for a fixed finite restriction is
absolute, since largeness just tests finite tables and a real.

### Selecting blocks

Make the following choices in $N$. For each $n>0$ restrict the
coefficients of the $R$ to magnitude at most $1/n$ and require all
the $f$ to avoid the labels frozen at previous $n$. Choose a maximal
subset of the $b$ coordinates which can be made constant on a large
fiber and fix such values. Call these coordinates frozen. Their
tuples are disjoint across $n$. On the chosen fiber every individual
value of any remaining coordinate has a fiber which fails largeness,
by maximality. The case of no frozen coordinates is allowed.

Fix $n$ temporarily. Choose witnesses on the fiber at fixed $d,c$
with blocks and orders tending to infinity. We may do the following
on a subsequence of blocks.

1. Exclude from the remaining coordinates all labels used by them
   on earlier selected blocks. For each next choice this excludes
   a finite union of fibers failing largeness. Its mass must be
   less than $1/2$ eventually, since otherwise conditioning would
   show it large. Restrict to the complement and renormalize.
2. While a remaining coordinate has an atom of mass at least
   $(\log m_j)^{-2}$ on block $j$, condition on the atom, fix the
   value and call the coordinate heavy on this block. Recompute
   the masses after each conditioning. The other coordinates,
   called light, now have all individual masses less than
   $(\log m_j)^{-2}$.

The total mass cost is at most a factor $2(\log m_j)^{2b}$. Applying
the conditioning estimate once to the combined restriction gives
probabilities $\mu=\mu_{n,j}$ satisfying (2) with some fixed
$d'=d'_n>0$, a fixed exceptional-set constant and orders tending
to infinity. Thin to fixed sets of heavy and light coordinates for
this $n$. On distinct blocks the supports in variable labels of all
unfrozen coordinates are disjoint. They also avoid the frozen labels
at this $n$, by pointwise distinctness. No signs have yet been tested.

The resulting exceptional sets $E_j$ for this subsequence belong as
a sequence to $N$. Pad by empty sets and discard sets larger than
$j m_j^{1/4}$, affecting only finitely many selected blocks. Use
[localization for the whole auxiliary order](supports.md#lists-along-the-iteration)
inside the model, on these codes with width $\lfloor m_j^{1/8}\rfloor$.
The union of the entries in the resulting model list belongs to the
original model and has size at most $\sqrt{m_j}$ eventually. The
countably many exceptional indices for this list of columns all lie
in $M$ by elementarity and the original avoidance property of $X$.
Therefore each of the $t$ further columns avoids $E_j$ eventually.
This argument applies separately for each $n$. We use no control on
the locations of exceptional sets obtained **after** taking signs.

### Controlling all correlations

Still fix $n$. Write $A_n(z)$ for the indicator of the desired signs
on the frozen tuple, $H_{n,j}(z)$ for that on the heavy tuple and
$L_s(z)$ for the indicator on the light coordinates at letter $s$.
Let $p$ be the independent-sign expectation of $L_s$, constant on
the selected blocks and at least $2^{-b}$ by distinctness. For
$D\subseteq m_j\setminus E_j$, $|D|\le t$, including the empty set,
put
$$
 Z_D(z)=\mu\big((L_s(z)-p)\chi_D(s)\big),\qquad
 \Delta_{n,j}(z)=\sum_D Z_D(z)^{2r}.
$$
Choose an integer $r=r_n>1$ with $r d'/2>t+1$. For this $n$ these
are polynomials of bounded degree. We claim
$$
 \tag{11}
 \|\Delta_{n,j}\|_\infty\le 3\quad\text{eventually},\qquad
 \mathbb E_z\Delta_{n,j}\longrightarrow0.
$$

For any assignment $z$, the sum of $|Z_D|^2$ over the terms of
magnitude greater than $m_j^{-d'/4}$ is at most $2$ for large $j$.
Indeed if there are $N'$ such terms the sum is at most
$1+N'm_j^{-d'}$ by (3), and at least $N'm_j^{-d'/2}$. We have
order at least $2t$ eventually. The small terms contribute at most
$(t+1)m_j^{t-rd'/2}=o(1)$ to $\Delta_{n,j}$. Hence
$$
 \Delta_{n,j}(z)\le 2\max_D |Z_D(z)|^{2r-2}+o(1)
$$
uniformly.

For independent signs, $\mathbb E_z Z_D=0$. Changing one sign can
change $Z_D$ by at most the sum of the light marginal masses of
that label. The sensitivities sum to at most $b$, and each is at
most $b/(\log m_j)^2$. For $b>0$ the bounded differences inequality
therefore gives
$$
 \Pr_z\{|Z_D|>\eta\}
    \le 2\exp(-2\eta^2(\log m_j)^2/b^2).
$$
This inequality follows by revealing the signs in turn and applying
the exponential moment bound for a centered variable in an interval
of the given length to the conditional expectation increments.
The union bound over at most $(t+1)m_j^t$ terms shows that the
maximum tends to zero in probability. Together with the uniform
bound this proves (11). With no light coordinates the errors vanish
identically.

### Two successive limits

Choose rational $0<\eta<2^{-t-3-b}$ and $K$ with
$1/(K\delta^2)<2^{-t-3-b}$. Use the polynomials
$$
 \begin{aligned}
 B_{n,j}(z)&=\mu_{n,j}\Big(\sum_\ell R_{\ell,s}(z)^2\Big),\\
 W_{n,j}(z)&=A_n(z)H_{n,j}(z)-\eta^{-2r_n}\Delta_{n,j}(z)-K B_{n,j}(z).
 \end{aligned}
$$
For each $n$ choose in $N$ a coefficientwise convergent subsequence
of the $B_{n,j}$ by diagonal compactness on the countable support.
Write $B_n$ for its limit. Along it $W_{n,j}$ converges
coefficientwise to
$$
 W_n=p_{H,n} A_n-K B_n,
$$
where $p_{H,n}$ is the independent-sign probability of the prescribed
heavy signs. Indeed the heavy tuples move on disjoint supports
avoiding the frozen labels. The nonnegative $\Delta_{n,j}$ has
expectation tending to zero by (11), so every one of its coefficients
tends to zero, even after multiplication by the fixed factor for
this $n$.

The $W_n$ now have degree and norm bounds independent of $n$.
The terms of potentially increasing degree have disappeared. By (7)
all coefficients of the squares used in $B_{n,j}$ tend uniformly
to zero as $n$ increases. Thus the same holds for $B_n$. Since
the frozen tuples are disjoint across $n$, each nonconstant coefficient
of $W_n$ tends to zero, while its constant is at least $2^{-b}-o(1)$.
Apply (8), subtracting constants, to obtain one $n$ with
$W_n(z_\alpha)>0$. Now apply (8) at this $n$ to obtain infinitely
many blocks with $W_{n,j}(z_\alpha)>0$. The uniform bound required
in this second application holds by (11) for the *fixed* $n$. This
order of the two applications avoids assuming any common exponent
$d'_n$ across $n$.

On these blocks all frozen and heavy signs agree, every $|Z_D|<\eta$,
and $B_{n,j}(z_\alpha)<1/K$. Impose the $t$ further column prescriptions.
Their columns are eventually distinct and outside $E_j$. The expansion
in (4) has absolute coefficient sum one, so the mass satisfying these
prescriptions and the light signs is at least
$$
 p(2^{-t}-m_j^{-d'})-\eta\ \ge\ 2^{-t-1-b}
$$
eventually. Discarding letters where an $R$ violates its tolerance
costs at most $1/(K\delta^2)$ by Markov's inequality. A fixed positive
mass survives on infinitely many blocks, so conditioning gives
largeness with unbounded orders. This holds for every choice of
the further prescriptions. It proves positivity for the original
finite group of requests and completes the construction of the
guides at a good row.


This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
