# Why the answers have to agree

The implications below are theorems of ZFC. No special set-theoretic hypothesis enters the
conversions. See
[Equivalence.lean](../../../lean/TopologyByExample/Theorems/ScottGames/ScottGame/Equivalence.lean),
[CountableSets.lean](../../../lean/TopologyByExample/Theorems/ScottGames/ScottGame/CountableSets.lean),
[Whole.lean](../../../lean/TopologyByExample/Theorems/ScottGames/WAnchors/Whole.lean) and
[Exact.lean](../../../lean/TopologyByExample/Theorems/ScottGames/WAnchors/Exact.lean).

## 1. The universal statements

Write $\mathsf S$ for the assertion that every locally compact Scott W dcpo is sober. The following
are equivalent to $\mathsf S$ over ZFC.

* Every locally compact Scott W dcpo is Baire.
* Every locally compact Scott W dcpo is first countable.
* The increasing choice conclusion of PR 3098 holds for every locally compact Scott W-space, even
  without directed completeness.
* At **any one point** of a core-compact Scott space, if the neighbourhood player wins there, the
  point has countable character. There are no assumptions on other points, on separation or on
  directed completeness.
* In every core-compact Scott space, if $K\ll U$ with $U$ open, any set of at most $\aleph_1$ points
  of $K$ is covered by countably many principal upper sets based in $U$. There is **no game
  hypothesis** here.

These are statements about whole classes. An individual example can be sober and still have a
winning point of uncountable character. A failure at even one such point lets us construct a
**different** space defeating sobriety and Baireness simultaneously.

**Easy directions.** The last assertion is the conclusion of the covering lemma. The trace and
reflection arguments use only this conclusion, and so give the assertion about individual points.
Thus every core-compact Scott W-space is first countable. PR 3098 gives increasing choices and, in
the dcpo case, sobriety. Increasing choices give Baireness for dcpos by taking the supremum. All
these implications also work if the choice statement is restricted to dcpos.

**The converse.** We show that *any* failure of the covering assertion gives a locally compact Scott
W dcpo that is neither sober nor Baire. This closes all the cycles of implications. The construction
factors through families of sets of countable ordinals. These are exactly the combinatorial data
needed to replace the Luzin set in the counterexample.

The same data suffice for the separate failures inside PR 3098 and for the complete lattice
examples. This will identify the set-theoretic strength of the proposed substitutions for a base,
including the version using the entire history of compact sets.

## 2. Extracting closed families from a failed cover

The obstruction consists of families $\mathcal H_t\subseteq 2^{\omega_1}$ indexed by
$t\in\mathbb Q$. Identify sets with their characteristic functions. Require the following.

1. Each family is closed in the cube, hereditary under subsets, and contains all singletons. For
   $s<t$ we have $\mathcal H_t\subseteq\mathcal H_s$.
2. For $s<t$, every sequence in $\mathcal H_t$ has an infinite subsequence whose **union** belongs
   to $\mathcal H_s$.
3. For each $t$, no countable subfamily of $\mathcal H_t$ covers $\omega_1$.

**Extraction.** Let $f:\omega_1\to K$ witness failure for $K\ll U$, repeating points if necessary.
Choose open sets $V_t$ so that
$$
                     K\ll V_t\ll V_s\ll U\qquad(s<t).
$$
Enumerate the rationals and insert each new set by interpolation between its nearest already placed
neighbours, using $K,U$ at the extremes. Put $E\in\mathcal H_t$ if for each finite $F\subseteq E$
there is $z\in V_t$ below every $f(\alpha)$ for $\alpha\in F$. This proves condition 1, since
exclusion is witnessed by finitely many positive coordinates.

Whenever $V_t\ll L$, with $L$ open, every $E\in\mathcal H_t$ has a **single** such bound in $L$ for
all its indices. Otherwise the open complements of $\downarrow f(\alpha)$, $\alpha\in E$, cover $L$.
A finite subfamily covers $V_t$, a contradiction. Taking $L=U$ proves condition 3, since countably
many covering members would give countably many bounds.

For condition 2, interpolate $V_t\ll L\ll V_s$. For a sequence $E_n\in\mathcal H_t$, take a joint
bound $z_n\in L$ for each $E_n$. The Scott lower-bound lemma gives a common predecessor in $V_s$ for
infinitely many $z_n$. It works for the union. The same argument applies to any infinite set of
indices.

The extraction is complete. No countability of the members of $\mathcal H_t$ has been used. We now
force that additional property in a new family.

## 3. Making the supports countable

Use the single-token construction with ranks $\alpha<\omega_1$. Choose a word
$e_\alpha:\mathbb N\to\alpha+1$ listing every ordinal through $\alpha$. Embed the doubled rationals
in the rationals, writing the two copies as $\ell(s)<h(s)<\ell(t)$ for $s<t$. Use the exponents
$p(s)<u(s)$ and the function $B$ from the construction. Assign natural weights $w_{cj}$ to pairs of
a cell and a column so that only finitely many pairs have weight below any fixed bound.

For a row $D$ of ranks at cell $c$ replace the mask rule by the following one. At height $s$ the
letters $\{e_\alpha(j):\alpha\in D\}$ at each column $j$ must be covered by
$$
\begin{array}{ll}
 \text{wide} & \text{at most } B(u(s),w_{cj})\text{ members of }\mathcal H_{\ell(s)},\\
 \text{narrow} & \text{at most } B(p(s),w_{cj})\text{ members of }\mathcal H_{h(s)}.
\end{array}
$$
Every singleton fits. A wide row at $t>s$ is narrow at $s$. The test is closed under membership
limits. Pad each finite list of covering sets with empty sets, then take a membership limit in each
slot. The limit is allowed by closedness. For any rank present in the limit, its letter in a given
column was covered on a large set, hence in one fixed slot on a large set.

**Countability.** If $D$ were uncountable, it would be cofinal in $\omega_1$. Its words would
collectively list all countable ordinals. The finite lists of covering sets in the countably many
columns would cover $\omega_1$ at a single threshold, contradicting condition 3.

**Thinning.** Given a sequence of narrow profiles at $s$, we can choose an infinite subsequence
whose entire union is wide at $s$. In each cell and column let $w=w_{cj}$, $m=B(p(s),w)$ and
$N=B(u(s)-p(s),w)-1$. For each of the $m$ slots we want the union of its covering sets from stage
$N$ on to belong to $\mathcal H_{\ell(s)}$.

## 4. Finishing the construction

At stage $n$ thin the remaining infinite set of indices for the slots with $N=n$. There are finitely
many. Apply condition 2 successively, and retain an infinite set. Pick its next index, then continue
with the later indices. Heredity preserves every earlier decision. In a fixed column the first $N$
terms and the combined tail now cost at most
$$
                    (N+1)m\le B(u(s),w)
$$
sets, as required. In particular, fixing one cell and using its wide families gives a new system
satisfying 1–3 **with every member countable**. For 2, a wide row at $t>s$ is narrow at $s$, and for
3 use countability.

For the Scott basis argument start with the ultrafilter and membership limit $E$ of strict profiles
at $s$. Select a sequence on which membership of every token eventually agrees with $E$. At stage
$n$ require the first $n$ tokens of $E$ to be present and omit the first $n$ tokens outside $E$ from
each of the first $n$ earlier profiles. These are finitely many large requirements. Any token
outside $E$ ever seen is eventually omitted. Thin as above. The tail unions are now wide and
decrease to $E$. This is exactly the selection used for the second chain. The rest of the
construction applies unchanged, giving the desired nonsober non-Baire W dcpo.

**The tree variant.** Send the countably many exceptional ranks to one ordinal and encode the other
ranks injectively by ordinals. Impose the ordinal test on the codes occurring in each row. Keep the
two colour channels. Supports stay countable, and patterns made only of exceptional representatives
pass the ordinal test. Include the finitely many colour agreements due at each stage of the diagonal
choice. They survive thinning. The two-row union estimate for viability still works, by
concatenating the two lists of ordinal covers, with only finitely many low-weight exceptions over
the whole array.

Thus the examples for the tree argument also follow from any failed cover. No hypothesis about the
size of a dominating family is needed.

## 5. The precise connection with the proposed substitution

For the class of locally compact Scott W dcpos, **each** of the following universal assertions is
equivalent to $\mathsf S$.

* Persistent compatibility with a compact set gives strong selection with compatibility in any
  prescribed open enlargement.
* At a strong anchor every request can be prepared in each neighbourhood.
* Every valid tree admits a refinement, given the supply of fresh children in the PR. We may drop
  all precision demands in this assertion.
* At each $d$ there is a winning point strategy that works for the intersection step when the
  replies are marks $m_n\ge d$. The nested carriers $K_n$ start compact, each is relatively closed
  in its predecessor, and each lies in the move and contains its mark. We ask for **one** point of
  the intersection above $d$.
* At each $d$ there is a strategy seeing all earlier carriers. Each next carrier must be inside the
  move and contain some point above $d$, with the same compactness and relative closedness. Again we
  ask for just one intersection point above $d$.

Indeed $\mathsf S$ gives first countability by the converse. Use the PR's bases for the first three
statements and use shrinking bases at $d$ for both games. If $\mathsf S$ fails, the covering
assertion fails. The packet variant just constructed supplies the counterexamples in the tree
argument to all five statements. The counterexample to the last two even allows every neighbourhood
demand at every current mark, and defeats every rule for choosing replies from the newly refined
carrier.

**A separate test using complete lattices.** One may replace all five assertions by first
countability for compact, coherent, sober, Baire, locally compact Scott W complete lattices. For the
converse take the countable-member families just obtained. They supply the support conditions in the
restricted lattice of the study. Closedness gives compact neighbourhoods and the union property
gives the decreasing tail unions for the Scott basis. The top still has uncountable character.

This last test explains how the 28 conditional rows can be equivalent even though some require
sobriety and others forbid it. A single bad winning point in a core-compact Scott space supplies
both kinds of examples.

This note was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
