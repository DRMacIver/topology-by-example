# Second check of the eight models: the parts on $Q$-sets

Reader: Claude (Opus 5.6). Started 03:39 UTC on 23 December 2026 (from `date`); the finishing time is at the end.

**Scope.** In `eight-models/`: `coding.md`, `one-random.md`, the choice rule in `extensions.md` ("Choosing a step"),
then `polynomials.md`, `labels.md`, `signs.md`, `transfer.md`. I read the rest of the common core only for its statements.
I checked by hand on paper: no computation was run and nothing was formalised. I did not open the other reader's report.
*Read* below means that I looked at the text in this session; *memory* means that I did not.

## Verdict

* **No error found**, and no contradiction with a known theorem.
* `one-random.md` is correct and independent of the construction. Its conclusion holds much more generally
  (Proposition A below): **if cov(M) = ℵ₁, then after one random real 𝔰 = cov(M) = ℵ₁.** Neither the special words $X$, nor
  $\mathfrak b>\aleph_1$, nor 𝔰 > ℵ₁ in the ground is needed for this part. So 6 Q T follows from *any* model of
  cov(M) = ℵ₁ < 𝔟, 𝔠 = ℵ₂, with an uncountable strong measure zero set, an uncountable Q-set and a Souslin tree.
* `coding.md` and the choice rule are correct **given** the core lemmas listed below. So 2 Q T, 2 Q S and 6 Q T
  stand or fall with the core.
* The sign argument (6 Q S) also survived a complete reading, given the core. It is the longest chain, with the most
  bookkeeping, and deserves one more reader for `labels.md` before anyone formalises it.
* Two places are too terse to formalise as written. The missing text is supplied in R1 and R2. Neither is a mathematical error.

## 1. Search for a contradiction

| Known fact | Source | Outcome |
|---|---|---|
| If cov(M) = ℵ₁ < 𝔟, a closed relation with countable sections over a strong measure zero set $S$ of size < 𝔟 reaches only countably many points of a Q-set. | Read: `Theorems/RothbergerQSet.lean`, `IsStrongMeasureZero.countable_qset_trace` | Consistent. Localization puts every Borel image of $U^n$ in $\prod m_j$ into one ground list, and all but countably many $x_\xi$ avoid that list. The notes therefore prove the same conclusion for $X$ and $U$. |
| With 𝔰 > ℵ₁ also, subsequential limits on $S$ meet a Q-set countably. | Read: same file, `subsequence_avoids_qset` | Consistent, for the same reason. The limits are Borel readings on $U$. |
| $U$ itself cannot be a Q-set (apply the first row to the diagonal). | Consequence of the first row | Consistent. Only subsets of $X$ are coded. |
| If cov(M) = ℵ₁ < 𝔟, uniformly avoiding words exist for any list widths. | Read: `StrongMeasureZeroAvoidance.lean`, `exists_uniformly_avoiding_words` | Agrees with the choice of $X$. The private lemma `exists_avoiding_words` needs only cov(M) = ℵ₁; Proposition A uses this. |
| Coding too early is fatal if some points of $U$ avoid narrow sets on whole blocks. | Read: `universe-combinations.md` on origin/main | The hypothesis fails here, since $U$ is captured by ground lists before any coding. |
| Countable-support iterations of length ω₂ of Borel orders $Q_\alpha\simeq P(2)^+\times Q_\alpha$ satisfy the parametrized diamonds; ♦(ℝ,≠) excludes Q-sets. | Read: Moore–Hrušák–Džamonja, arXiv math/0608641, Theorems 6.6 and 6.16, Remark 6.7 | Does not apply. The orders are not Borel, and they are chosen from names for subsets of $\omega_1$. Remark 6.7 needs a choice of orders independent of the first coordinates of the first ω₁ generics, and coding violates exactly this. |
| Forcing with a Souslin tree gives ♦(ℝ,≠), so there are no Q-sets just afterwards. | Read: the same, Theorem 6.15; `SouslinExtension/QSet.lean` | Consistent. In 2 Q S and 6 Q S, $X$ is not a Q-set right after a tree step. It becomes one only at the end, because coding steps are cofinal and treat the new subsets. |
| At least ℵ₁ random reals destroy all uncountable Q-sets. | Read: `RandomSouslin/QSet.lean`, `randomPoset_not_existsQSetIn` | Does not apply to one real. The theorem assumes `aleph1In M ⊆ κ`; here κ = ω. |
| One random real: 𝔟 and 𝔡 are unchanged, cov(N) ≥ 𝔟, non(N) ≤ 𝔡, and cov(M), non(M) are unchanged. Old sets keep or lack strong measure zero as before. | Read: Bartoszyński–Rosłanowski–Shelah, arXiv math/9406229, Theorem 1.1, Section 2, Theorem 2.2 | Agrees. Their proof for cov(M) is the argument in `one-random.md`. A text search of the paper for "split" found nothing, so I have no published source for 𝔰 = ℵ₁. |
| 𝔱 ≤ 𝔰 ≤ non(M), non(N), 𝔡 and 𝔱 ≤ add(M). | Memory | Consistent: 6 Q T has 𝔱 = 𝔰 = cov(M) = ℵ₁ and 𝔟 = non(M) = cov(N) = ℵ₂. |
| Under MA, one random real leaves cov(M) large. | Follows from Theorem 1.1(5) above | No conflict. The ground here has cov(M) = ℵ₁. |

## 2. Core lemmas used and taken as given

* **C1** (`vertices.md`): the growth of $m_j$; the set $X$ (members pairwise eventually different; each ground list of width $\sqrt{m_j}$ is eventually avoided by all but countably many); $J^n$ is ccc with the Sacks property.
* **C2** (`extensions.md`, statement 4): the section and localization properties of $U$ in $W_i$, with lists in $V$.
* **C3** (`supports.md`, "Lists along the iteration"): eventual lists in $V$ for names, also for $\Theta_{i,n}$ and inside the models.
* **C4** (`guides.md`, "Borel choices" and the recursion of length ω₁): extension of a countable list of Borel requests, given Borel positivity tests.
* **C5** (`guides.md`, trees): ranks, pure decisions and pure localization from request (1).
* **C6** (`supports.md`): coherent patterns, ccc also with ℵ₁ guides, pure truth and its ranks, the product with an old ccc order when guides are countable.
* **C7** (`extensions.md`): statements 1–3 (embeddings, induced generics, extension property) and the quotient lemma $C_n*C_k\simeq C_{n+k}$. I followed the proof of the quotient lemma and the two-model argument at a $C_l$ step, since the choice rule rests on them, and found no fault.

`one-random.md` uses only C1 and C3, and Proposition A removes even these.

## 3. `coding.md`

| Item | Verdict | What was checked |
|---|---|---|
| Finite tables | CORRECT | Hoeffding gives $2e^{-\sqrt m/2}$ for each $A$, with at most $(j+1)m^j$ sets $A$. |
| The generic branch codes $Y$ | CORRECT | The sign at column $x(j)$ is a clopen test, so both "eventually $+$" and "eventually $-$" are $F_\sigma$. They cover $X$ because every $\xi$ has its $B_\xi$ in every fan. |
| Conditioning | CORRECT | With $a\ge m^{-d/10}$ we have $am^{-d/4}\ge m^{-0.35d}$, which dominates $m^{-d}$. So $N\le 2a^{-1}m^{d/4}\le 2m^{0.35d}$ and $nN\le 2j\,m^{0.0875}\le m^{1/4}$. Take *all* bad characters at once. Then no nonempty $A$ off the new $E$ is bad. |
| Finite unions; $m_j^{o(1)}$ parts | CORRECT | The exponent $d$ is fixed along the sequence while the order tends to infinity. |
| Thinning | CORRECT | The new bound $m^{-d}+m^{-\tau/4}$ is at most $m^{-\min(d/2,\tau/8)}$ for large $j$. Repeated samples do no harm. |
| Positive sets, ideal, estimate (4) | CORRECT | The nonconstant terms of the product have total absolute coefficient below 1. |
| Countably many prescriptions suffice | CORRECT | The union of a localized list has size at most $m^{1/8}\cdot jm^{1/4}\le\sqrt m$. A column outside $D$ avoids $E_j(u)$ from a point depending on $u$, which is enough. Columns in $F$ may lie in $E_j$; this is harmless, as $\mu$ already lives on $B_F$. |
| The list request (1) | CORRECT; see R1 | At $k$, blocks $j_l\le k$ give at most $(k+1)m_k^{\epsilon/8}$ letters, and later blocks give at most two answers per instance. The final width is $m_k^{\epsilon/4+\epsilon/3}$, below $m_k^\epsilon$. |

**R1 (order of choices in the list request).** The text closes $D$ under exceptional indices of the retained sequences, while those
sequences depend on $F\subseteq D$. There is no circle, but the order should be stated:

1. For every finite $F\subseteq\omega_1$, every pattern $P$ and every $q$, fix the Borel retained sequence $R(P,F,q)$. It is defined without
   mentioning $D$ or $L$.
2. For each $(P,F,q)$ let $c(P,F,q)$ be the countable set of indices not eventually avoiding the localized union of its exceptional sets.
3. Put $D_0=\varnothing$, $D_{r+1}=D_r\cup\bigcup\{c(P,F,q):F\in[D_r]^{<\omega}\}$, $D=\bigcup_rD_r$. This is countable.
4. Define $L$ from the countably many $(P,F)$ with $F\in[D]^{<\omega}$.
5. Given a pattern, parameters $Y$ and any finite $G\subseteq\omega_1$, put $F=G\cap D$. Choose $q$ with $c_q$ past the threshold for
   $(P,F,Y)$. The letters of $R(P,F,q)(Y)$ satisfy the pattern together with (1): below $c_q$ by the imposed equalities, from $c_q$ on by the list.
   The columns of $G\setminus D$ eventually avoid its exceptional sets and are distinct, so (4) and conditioning give largeness on $B_G$.

## 4. `one-random.md`

Every step is correct.

| Step | Verdict | What was checked |
|---|---|---|
| Supply of columns | CORRECT | $m^{1/4}\cdot4(n+1)^4\le\sqrt m$ eventually. |
| cov(M) = ℵ₁ | CORRECT | Borel–Cantelli with $\sum1/n^2$. |
| Splitting family | CORRECT | $P(A\cap\{r=b\})-p/2=\frac12\mathbb E(1_A\varepsilon_i)$, so a listed column has inner product at least $p/2$. Bessel gives at most $4/p\le4n^2$ columns. The final comparison is $P(E\setminus D)>P(E)/8$ against $<P(E)/16$. |
| 𝔱 = ℵ₁ | CORRECT | Also immediate from 𝔱 ≤ 𝔰. |
| The Q-set | CORRECT | The reading of codes is the Lean lemma `exists_continuous_reading`. The Boolean value of a universal statement over an old set is a meet of units. Take $|X|=\aleph_1$. |
| 𝔟, 𝔠, strong measure zero, Souslin tree | CORRECT | The algebra is even σ-linked: conditions of relative measure above 1/2 in a fixed clopen set are pairwise compatible. |

**Proposition A.** *If cov(M) = ℵ₁, then after adding one random real 𝔰 = 𝔱 = cov(M) = ℵ₁.*

*Proof.* Let $h(n)=4(n+1)^4$. There is $F\subseteq\omega^\omega$ of size ℵ₁ such that for all sets $S(n)$ with $|S(n)|\le h(n)$ some $f\in F$
has $f(n)\notin S(n)$ eventually (`exists_avoiding_words`; for width $(n+1)^2$ this is Theorem 1.3 of Bartoszyński–Rosłanowski–Shelah).
Read the random real as independent fair bits $r(n,i)$, $n\ge1$, $i\in\omega$.

*Covering.* Given a name $w$ for an element of $\omega^\omega$, let $S(n)$ be the set of $i$ with $P(w(n)=i)\ge1/n^2$. It has at most $n^2$ elements.
For $f\in F$ avoiding $S$ eventually, $\sum_nP(w(n)=f(n))<\infty$, so almost surely $w$ and $f$ are eventually different. The ℵ₁ meagre sets
"eventually different from $f$" therefore cover $\omega^\omega$.

*Splitting.* Put $F_f=\{n\ge1:r(n,f(n))=1\}$. Let $G$ be a name for an infinite set of positive integers. Enumerate the pairs $(E_k,b_k)$, $k\ge1$, of a
nonempty clopen set and a bit. For $k,N\le n$ put $A=E_k\cap\{n=\min(G\setminus N)\}$ and $p=P(A)$. Put $i$ into $S(n)$ if for some such $k,N$ we have
$p\ge1/n^2$ and $|P(A\cap\{r(n,i)=b_k\})-p/2|\ge p/4$. By Bessel's inequality $|S(n)|\le n^2\cdot4n^2\le h(n)$. Take $f\in F$ avoiding $S$ eventually.
If $F_f$ failed to split $G$ with positive probability, there would be $b$ and $N_0$ such that
$D=\{r(n,f(n))=b\text{ for all }n\in G,\ n>N_0\}$ has positive probability. Choose $k$ with $b_k=b$ and $P(E_k\setminus D)<P(E_k)/16$. Choose
$N>\max(k,N_0)$ past the exceptions of $f$, with $\sum_{n\ge N}1/n^2<P(E_k)/2$. The sets $A$ for this $N$ and $n\ge N$ partition $E_k$. Those with
$p\ge1/n^2$ have total measure above $P(E_k)/2$, and on each the bit at $f(n)$ differs from $b$ with conditional probability above 1/4. Hence
$P(E_k\setminus D)>P(E_k)/8$, a contradiction. Finally 𝔱 ≤ 𝔰. ∎

**Consequence.** For the T rows, cell 2 gives cell 6 by one random real. Conversely 6 Q T does not need the ground to have 𝔰 > ℵ₁, so for this row alone the
fans of the iteration may use any ultrafilters. This does **not** settle the S rows: I know no proof that one random real preserves
Souslin's hypothesis over 2 Q S. Laver's theorem over MA(ℵ₁) is in Lean (`randomPoset_not_existsBinarySouslinTreeIn`), but MA(ℵ₁) fails in 2 Q S.

## 5. The choice rule in `extensions.md` (2 Q T, 2 Q S, 6 Q T)

| Item | Verdict | What was checked |
|---|---|---|
| 2 Q T: coding steps keep the Souslin tree | CORRECT given C6 | All steps have countably many guides (stems), so $P_\kappa\times S$ is ccc. |
| $S$ stays Souslin in every $C_k$: force with $S$ | CORRECT given C7 | $C_n*S$ is ccc for every $n$, which is what the lifted orders need. A branch of a splitting tree gives an uncountable antichain. |
| Otherwise use $C_k$ below $B$ | CORRECT given C7 | $C_n*C_k\simeq C_{n+k}$ is ccc. $B$ forces a failure of the Souslin property, and this persists since ω₁ is preserved. |
| Guides for $S$ | CORRECT | A level is countable, and one node $s_q$ witnesses all requests at once, so the countable-alphabet proof of (1) applies. |
| Guides for $C_k$, dense in every lift | CORRECT; see R2 | With $z_0$ outside the model, the finite joint requirement on $(w,z_0)$ is a true model event. Its section in $z$ is positive by statement 3. |
| Extension property at a $C_l$ step | CORRECT | Two models are needed, as the text says. First find $y$ over $M$ with $(x,z_0)$ fixed, then vary $z$ over $M'\ni M,x$. |
| Coding is unaffected by tree and vertex steps | CORRECT | Coding uses only C2 and C3, which hold at all completed cuts. $Y$ is an arbitrary element of $W_i$. |
| No Souslin tree in the final model | CORRECT | A final tree appears at a proper cut, is Souslin there, and has a later destruction task. |

**R2 (which $z_0$, and why the request is Borel).** Let $M$ contain the code of $R$, and let $z_0\in U^k$ have distinct entries outside $M$ with
$\{u:R(u,z_0)\}$ positive. The request is: for $u$ with distinct entries, disjoint from the countable set $(U\cap M)\cup z_0$ and with $R(u,z_0)$, the set
$R(u,\cdot)$. Its hypothesis is Borel, because only countably many points are excluded. For finitely many such $u$, let $w$ list their distinct entries.
The joint test $\bigwedge_aR(u^a,z)$ is a Borel test in $(w,z)$ with code in $M$, true at $(w,z_0)$, whose entries are distinct and outside $M$. Statement 3 with
first tuple $w$ makes its $z$-section positive. In the lift the guide contains $R(u,\cdot)$ on the Boolean value of $\{u:R(u,z_0)\}$, which is positive.
In cell 6 the code of $R$ belongs to every good model containing the index of the guide, so the later sign requests treat it as an earlier request.

## 6. The sign argument (6 Q S)

| Item | Verdict | What was checked |
|---|---|---|
| `polynomials.md`: uniform convergence | CORRECT | Disjoint blocks and random $r$th roots of unity kill the mixed terms of degree $r$. |
| (7) small coefficients give small $L^2$ norm | CORRECT | The fourth-moment induction gives $6\cdot3^d3^{d-1}=2\cdot3^{2d}$ for the middle term, as needed. |
| (8) from (5) | CORRECT | Each coefficient is marked at most once, so the thinned sums are bounded by a constant plus $\sum2^{-k}$. |
| (9), the transfer $K_D$ | CORRECT | Contractive, since restriction sets the other variables to zero. |
| (10), commuting with evaluation | CORRECT | The offending monomial has coefficient at least $1/k>1/(2k)$, so its labels lie in $A_k$. Signs need to agree only on a fixed finite set. |
| `labels.md`: good models and rows | CORRECT | Conditions in $M_0$ mention only rows below $\alpha$, so row $\alpha$ is free at the lower bound. |
| (5) at cut 0 | CORRECT | The Sacks argument shows that new dense open sets of Cohen conditions contain old ones, hence $c_\alpha$ is generic over $N_0(x)$. |
| Compression of ordinals; canonical tuple | CORRECT, given C2 and C4 | Replacing entries outside $D_\rho$ one at a time gives closure of the entry sets under intersection. |
| The lift and the row step | CORRECT, given C4 and C7 | I found no hidden enumeration of $M[G_i]$. This is the least detailed part of the text. |
| `signs.md`: ordinary alphabets, levels, vertices | CORRECT | $H_n-K\sum P^2$ has limsup at least $2^{-b}$ at $z_\alpha$; a positive value forces the signs and $\sum P^2<\delta^2/4$. |
| `signs.md`: coding alphabet, blocks | CORRECT | The mass cost $2(\log m)^{2b}$ is $m^{o(1)}$, so one conditioning suffices. The exceptional sets are chosen before the signs, inside $N$. |
| (11) | CORRECT | The large terms have square sum at most 2. The small ones sum to at most $(t+1)m^{t-rd'/2}$. Bounded differences give $\exp(-c(\log m)^2)$ against $m^t$ terms. |
| Two successive limits | CORRECT | The degree $2br_n$ is unbounded in $n$, but occurs only at fixed $n$. The limits $W_n$ have uniform bounds. |
| `transfer.md`: single steps, countable limits | CORRECT, given C6 and C7 | Induction on the maximum rank. Terminal answers are fixed by (9). Property 3 uses one condition at a time. |
| Applying the transfer; vertex steps | CORRECT, given C7 | (6) passes through finite signed sums. At a $C_l$ step an old tuple $y$ in the bad set reduces to $N_i(x,y)$. |

Two dependencies to keep in mind. (5) at cut $i$ must be proved for *all* tags at least $i$, before the ultrafilters of step $i$ exist; the text does this
because all keys are present at cut 0. And the row request at index $\alpha$ is installed only when it preserves positivity, so the construction is
defined before one knows which rows are good.

## 7. Lean plan: 6 Q T from 2 Q T by one random real

Assume a countable transitive model $M$ with: ¬`BoundingNumberEqAleph1In`, `MeagreCoveringEqAleph1In`, `ContinuumEqAleph2In`, `ExistsQSetIn`,
¬`BorelIn`, `ExistsBinarySouslinTreeIn`. Nothing about 𝔰 is needed. Such an $M$ is exactly what the library lacks. The steps below turn it into 6 Q T.
Use `randomPoset M ω`; the general theorems ask only for `ZFSet.omega ⊆ κ`.

**Already in `lean/TopologyByExample/Forcing`** (statements read, files not rebuilt)

| Fact | Name |
|---|---|
| ccc | `randomPoset_hasCCC` (`Examples/RandomModel`) |
| ω₁ preserved | `ccc_aleph1In_eq` |
| New functions bounded by old ones | `randomPoset_omega_omega_bounding` |
| 𝔟 = ℵ₁ unchanged; 𝔡 = ℵ₁ unchanged | `randomPoset_boundingNumberEqAleph1In_iff`, `randomPoset_dominatingNumberEqAleph1In_iff` (`RandomExtension/Bounding`) |
| Failure of Borel's conjecture persists | `randomPoset_not_borelIn` (`RandomExtension/Borel`) |
| Souslin tree survives | `randomPoset_preserves_binarySouslinTree` (`Examples/RandomCichonBase`) |
| Conditions as sets of positive measure; events; finite exhaustion; comparison of measures in the model | `MeasureRep`, `event`, `exhaust_decides`, `compare`, `randomMeasureRep` (`RandomSouslin/`) |
| 𝔰 = ℵ₁ gives 𝔱 = ℵ₁ | `splittingNumberEqAleph1In_implies_towerNumberEqAleph1In` (`Examples/CountablyClosedPart1`) |
| 𝔟 > ℵ₁ gives non(M) > ℵ₁ | `meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In` (`Examples/CichonInternal`) |
| cov(M) = ℵ₁ refutes MA(ℵ₁) | `martinAxiomAleph1In_implies_not_meagreCoveringEqAleph1In` |
| 𝔡 > ℵ₁ refutes the closed partition | `not_closedPartitionIn_of_not_dominatingNumberEqAleph1In` (`Universe/Partition`) |
| A Q-set gives $2^{\aleph_1}=\mathfrak c$ | `ExistsQSetIn.powerAleph1EqContinuumIn` (`Universe/Rows`) |
| The final row | `UniverseProfile.Holds`, `UniverseProfile.Realised` (`Universe/Properties`) |

Outside `Forcing`: `exists_avoiding_words` (private, in `Theorems/StrongMeasureZeroAvoidance`) and `IsQSubset.exists_continuous_reading`
(`Theorems/RothbergerQSet`). Both concern the full universe, not a transitive model.

**New, in order**

1. **Definition `AvoidingWordsIn M h`**: a sequence $(f_\xi)_{\xi<\omega_1}$ in $M$ such that each sequence in $M$ of sets of size at most $h(n)$ is eventually avoided by all but countably many $f_\xi$.
2. **Lemma.** `MeagreCoveringEqAleph1In M` implies `AvoidingWordsIn M h` for each $h\in M$. Repeat the table argument of `exists_avoiding_words` in $M$, or transfer it as the files in `Forcing/Bridge` do.
3. **Definition: coins** $r(n,i)$, the bit of the generic at the code of $(n,i)$, with independence for `coinMeasure`.
4. **Lemma (names as events).** For a name of a function $\omega\to\omega$, the events "$w(n)=i$" are regular sets, and in $M$ there is a list containing every $i$ of probability at least $1/n^2$, of size at most $2n^2$. The factor 2 leaves room for approximate comparison through `compare`.
5. **Lemma (Borel–Cantelli for names).** If the probabilities of events named in $M$ are summable, only finitely many hold in the extension.
6. **Theorem.** `AvoidingWordsIn M h` implies `MeagreCoveringEqAleph1In` in the extension. Needs 4, 5 and the passage from $\omega^\omega$ to trees on Cantor space.
7. **Lemma (Bessel).** In a probability space with independent fair signs $\varepsilon_i$ and an event $A$ with $P(A)=p>0$, at most $4/p$ indices have $|\mathbb E(1_A\varepsilon_i)|\ge p/2$. Pure Mathlib.
8. **Lemma (density).** Every event of positive measure has relative measure above 15/16 in some basic clopen set.
9. **Lemma (column lists).** For a name of an infinite set, the lists $S(n)$ of Proposition A, slightly enlarged, belong to $M$ and have size at most $h(n)$.
10. **Theorem.** `AvoidingWordsIn M h` implies `SplittingNumberEqAleph1In` in the extension. Needs 7, 8, 9.
11. **Lemma (internal reading).** In $M$ with 𝔟 > ℵ₁, for a Q-set $X$ of size ℵ₁ and $a:X\times\omega\to\omega$ in $M$ there are $f_n$, each depending on a finite prefix, with $f_n(x)=a(x,n)$ eventually for each $x\in X$.
12. **Lemma.** A name for a subset of $X$ has in $M$ clopen approximations $E_{x,n}$ with errors at most $2^{-n}$, given by integer codes.
13. **Theorem.** If 𝔟 > ℵ₁ in $M$ and `ExistsQSetIn M`, then `ExistsQSetIn` in the extension by `randomPoset M ω`. Needs 5, 11, 12.
14. **Lemma.** $\mathfrak c=\aleph_2$ in $M$ gives $\mathfrak c=\aleph_2$ in the extension. `randomAleph2_continuum` treats κ = ℵ₂; for κ = ω repeat its count of names.
15. **Assembly** of the thirteen values.

Steps 1–15 do not mention the iteration, so they can be formalised now, whatever happens to the core. The main cost is in 4, 9 and 12, where real probabilities must be
replaced by comparisons available in $M$. As far as I could see, `compare` covers conditions and not arbitrary events, so approximate events by finite unions of
conditions first (`exhaust_decides`, `exists_biUnion`).

## 8. What I did not check

* The proofs behind C1–C6, except where stated.
* The capture steps, the power and plain rows, `promises.md`, `towers.md`, `alignment.md`.
* Whether anything here is new. Proposition A may well be known.

This note was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.

Finished: Wed Dec 23 03:48:19 UTC 2026.
