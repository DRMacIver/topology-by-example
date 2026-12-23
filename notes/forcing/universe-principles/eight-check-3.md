# Check 3: the part on Souslin's hypothesis with a large power ("2 power S", "2 plain S")

Reader's report on `eight-models/promises.md`, `towers.md`, `alignment.md` and the passages of `README.md` about
$H_\kappa$. Begun 03:39 UTC, 23 December 2026 (from `date`). I did not read the other checks. Nothing was compiled.

**Marks.** [read: …] = I read it now, at that place. [memory] = recalled, not looked up. [proved here] = proof in this report.

## 0. Verdict

* **I found no error, and no conflict with a known theorem.** Granting the core (section 1), 2 power S and 2 plain S follow.
* Each lemma is CORRECT, or CORRECT AFTER REPAIR where the text skips a step. All repairs are short and are given in full.
* **The library's method does not give a shorter proof as it stands.** Used after the reals it collapses $\aleph_2$. Used
  between the reals it destroys the chain condition of the remaining iteration. Both are proved in section 3.
* The new parts are really needed: promises conditional on the pattern order, the two-dimensional system $(W_i,H_i)$, and the
  permutation argument. The part on adding no reals has a close relative which is already in Lean (`Forcing/NoNewReals`).

| Statement | Place | Verdict |
|---|---|---|
| Normal splitting trees suffice; product test for targets | promises, start | CORRECT |
| Room for new marks (disjoint tuples) | promises | CORRECT |
| Density of high marks | promises | CORRECT AFTER REPAIR (R1) |
| Avoiding finitely many paths | promises | CORRECT |
| Master for one model, for all patterns | promises | CORRECT |
| Masters for towers | promises | CORRECT AFTER REPAIR (R2) |
| Uniform trace for countably many pictures | promises | CORRECT AFTER REPAIR (R3) |
| The system $H_i$, complete embeddings, mixing | towers | CORRECT |
| Transfer to later ccc lifts | towers | CORRECT |
| Tower assertion, all cases | towers | CORRECT AFTER REPAIR (R4) |
| $H_\beta$ keeps $T_\beta$ ccc | towers | CORRECT |
| Traces (12), (13); no new countable sequences | towers | CORRECT AFTER REPAIR (R5) |
| Single step with two aligned models | alignment | CORRECT AFTER REPAIR (R6) |
| Interval assertion (14) | alignment | CORRECT |
| $\aleph_2$-chain condition at proper cuts and at $\kappa$ | alignment | CORRECT AFTER REPAIR (R7) |
| Bounded presentations | alignment | CORRECT |
| Permutations; Souslin's hypothesis | alignment | CORRECT AFTER REPAIR (R8) |
| Values after $H_\kappa$; the collapse | README | CORRECT AFTER REPAIR (R9) |

No entry is GAP or FALSE.

## 1. What is used from the core, and nothing else

All of these are in `supports.md` or `README.md` [read: there]. I take them as given.

* **C1.** $W=V[A_\kappa]$ satisfies CH; $A_\kappa$ is countably closed and $\kappa$-cc, $\kappa=\omega_2$; $2^{\aleph_1}\ge\aleph_3$ in $W$.
* **C2.** $T_D$ is the order of countable patterns. On a countable domain there is one pattern up to finite changes, and all finite
  changes are allowed. Patterns extend to any countable domain. Patterns which agree on the overlap are compatible.
* **C3.** With countable alphabets, $T_0\times Z$ is ccc for every ccc $Z$ from before the preparation. So $P_i\times T_i$ is ccc and
  $T_i$ is ccc in $W_i$.
* **C4.** $P_i$ is ccc, prefixes are complete, $P_i$ is a direct union at cuts of uncountable cofinality, and $P_i$ has a dense subset of size
  $\le\aleph_1$ for $i<\kappa$.
* **C5.** The map of $P_{ij}\times T_j$ to $T_i$ which pulls compatibility back.
* **C6.** The recipe for $P_i$ is defined over $A_i$. Discrete coordinates are allowed, and there are $\kappa$ of them above each cut.
* **C7.** The values in $W_\kappa$: $\mathfrak b=\mathfrak s=\mathfrak c=\aleph_2$, $\operatorname{cov}(\mathcal M)=\aleph_1$, and $U$ has strong measure zero.

Vertices, guides, lists and $\Theta_{i,n}$ are **not** used otherwise. So this part is a theorem about any iteration with C1–C6:
*there is an order over $W_\kappa$ which is $\kappa$-cc, adds no countable sequences of ordinals and leaves no Souslin tree.*

## 2. Search for a contradiction

1. **Large power and weak diamond.** $2^{\aleph_0}<2^{\aleph_1}$ holds in $W_\kappa$ and at the end, so the weak diamond holds in both
   (Devlin–Shelah [memory]). It does not give a Souslin tree. CH gives the weak diamond too, and CH with Souslin's hypothesis is
   `exists_ctm_ch_souslinHypothesis` [read: `lean/TopologyByExample/Forcing/NoNewReals/Main.lean`].
2. **$\mathfrak b=\mathfrak c=\aleph_2$ and no new reals.** Such a model keeps all its cardinal invariants of reals. No theorem I know builds a Souslin
   tree from $\mathfrak b$ or $\mathfrak s$ large. Cell 2B power S, with $\mathfrak b=\mathfrak s=\mathfrak c=\aleph_2$, is already realised
   [read: `notes/forcing/universe-combinations.md`, "Destroying all Souslin trees at once"].
3. **Collapse of $\mathfrak c$.** This is the dangerous point. The one-step order, forced over a model of $\mathfrak c=\aleph_2$, collapses $\aleph_2$
   (3.1). $H_\kappa$ escapes because each factor $R(T_i)$ is taken in $W_i[F_i]$, a model of CH, and codes only reals of $W_i$. The union over
   $i<\kappa$ gives no map of $\omega_1$ onto the reals. The chain condition proof bears this out.
4. **Iterations adding no reals.** Adding no reals at each step does not suffice at limits [memory: Shelah]. The notes say so and prove the
   uniformity directly. Their argument has the shape of the proof already in Lean.
5. **Number of trees against length.** There may be $\aleph_3$ trees and only $\kappa$ steps. Each step treats all targets at once, and each final
   tree occurs at a cut below $\kappa$ by the chain condition. No enumeration is used.
6. **A tree inside the pattern order.** Let $S$ be the tree of patterns on initial segments of a block of $\omega_1$ coordinates above $i$. It is
   ccc by C3, so it is a coherent Souslin tree in $W$. If $R$ killed it at stage $i$, then $T_i$, which has it as a factor, would lose the ccc.
   But $S\times S$ is not ccc, so $S\times T_i$ is not, and $S$ is **not** a target at $i$. For $\alpha$ after the block, $T_\alpha$ no longer contains these coordinates, and
   in $W$ the product $S\times T_\alpha$ is a pattern order, hence ccc. So this obstruction is gone, and later stages (or $P$ itself, on discrete coordinates) can deal with $S$. The construction passes this test.
7. **Trees which are never a target.** One could fear a tree $S$ with $S\times T_\alpha$ not ccc for every $\alpha$. The permutation argument excludes it,
   and there the discrete coordinates are essential, since only for them does $P_{\alpha\kappa}$ project onto the pattern order.
8. **$\omega_1$.** $H_\kappa$ adds no countable sequences of ordinals, and each $P_{i\kappa}$ stays ccc over $W_i[F_i]$. So $\omega_1$ is safe in both orders of forcing.

## 3. Why the library's method is not a shortcut

The library's order $R$ is `treePoset` [read: `Forcing/TreePoset/Poset.lean`, `Main.lean`, headers of the other files]. Its main lemma
`exists_free_extension` is the avoidance lemma of `promises.md` for trivial $T$. The rows with $2^{\aleph_1}=\aleph_3$ and no Souslin tree
(`exists_noTree`, `exists_miller_noTree`) alternate $R$ with a proper order adding reals, with countable supports over CH
[read: `Forcing/JointProfiles/SouslinFree.lean`]. The name `realised_miller_noTree_power` does not occur; the nearest are
`exists_miller_noTree (power : Bool)` and `realised_miller_noTree_power_localization` [read: search].

### 3.1 After all the reals: $R$ collapses the continuum [proved here]

**Claim.** If there is a Souslin tree, $R$ makes the old continuum an ordinal of size $\aleph_1$. So over $W_\kappa$ it collapses $\aleph_2$.

*Proof.* Fix a normal splitting Souslin tree $S$, and for each $\delta<\omega_1$ an enumeration of level $\delta$. Let $A$ be the generic antichain in $S$. For
each $\delta$ let $f_0,f_1,\dots$ list, in the order fixed, the nodes of level $\delta$ above no member of $A$ of height below $\delta$. Let
$n_0<n_1<\cdots$ be the indices with $f_n\in A$, and let $\delta$ code the real $k\mapsto n_k\bmod2$ when there are infinitely many.

Given a condition $p$ and an old real $z$, first put the whole-tree promise for $S$ into $p$. Take a countable elementary model containing $p$ and $S$, of
height $\delta$. The usual fusion gives $q\le p$ which decides $A$ below $\delta$, has all its marks below $\delta$, and has for each of its countably many promises
infinitely many disjoint tuples on level $\delta$ free of its marks. In particular the list $f_n$ is infinite and known.

Now deal with $f_0,f_1,\dots$ in order, and between these steps deal with the promises. At any time finitely many $f_n$ are done and finitely many nodes of level
$\delta+\omega$ are protected.

* For the next promise, choose a tuple on level $\delta$ which contains no $f_n$ already done. This excludes finitely many tuples of a disjoint family.
  Extend it to level $\delta+\omega$ in the promise and protect its nodes.
* To define $n_k$, take $n$ with $n\equiv z(k)$ modulo 2, larger than all indices done, with $f_n$ below no protected node, and mark $f_n$. For each
  index skipped, mark a proper extension of $f_m$ below level $\delta+\omega$ which is below no protected node. It exists, since the tree splits and
  finitely many nodes are protected.

The union is a condition, with room on level $\delta+\omega$. No later condition can mark a skipped $f_m$, because $f_m$ is comparable with a mark. So this condition
forces that $\delta$ codes $z$. Hence every old real is coded by some $\delta<\omega_1$. $\square$

So "first $P_\kappa$, then the library's iteration" destroys $\mathfrak c=\aleph_2$. The $\aleph_2$-chain condition theorem of the library assumes CH
[read: `ProperIteration/ChainCondition.lean`], in agreement with this.

### 3.2 Between the reals, with the plain $R$ [proved here]

Let $D_0$ be a set of discrete coordinates above $i$ of order type $\omega_1$, and let $S$ be the tree of patterns on initial segments of $D_0$. Its levels are countable, incomparable nodes are
incompatible patterns, and $T_i$ is ccc. So $S$ is Souslin in $W_i$, and the plain $R$ of $W_i$ adds an uncountable antichain in $S$. Each pattern on discrete coordinates is a condition of
$P_{i\kappa}$, and incompatible patterns are incompatible conditions. So $P_{i\kappa}$ is no longer ccc. So the plain $R$ cannot be put between the steps of the fixed chain $P_i$. Some condition on the targets, such as "$S\times T_i$ is ccc", is forced on us.

### 3.3 One countable-support iteration in the library's style

**Settled later, negatively:** see `eight-short.md`. The missing statement below is false, and the recommendation in section 8 to try it first is void.

One would like to alternate the ultrafilter tree step with the plain $R$ in one `CSIterSpec` over CH, choosing each ultrafilter in the current model. This would
make conditional promises, towers and permutations unnecessary, and the chain condition would be `csIter_hasAleph2CC`. What is missing is one statement.

> **Missing.** In a countable-support iteration of these steps over CH, the section property and the localization property of $U$ hold at every limit cut
> below $\omega_2$.

$R$ does no harm at its own step, since it adds no reals and both properties speak only of reals and countable subsets of $U$. The trouble is at limits. The core's
proof there uses that every condition agrees with the pattern of the model up to finitely many places. It treats **all** tuples of $U$ outside the model
at once. A fusion treats countably many tasks, while the tuples are uncountably many. I have neither a proof nor a counterexample. If it is true, it
would shorten 2 power T as well. **I do not claim it.** The core for 2 power T does not contain it.

### 3.4 Two other shortcuts which fail

* *Names in $W$ for the conditions of $R$ (a Mitchell-type product $P_\kappa\times H'$).* If a mark may depend on the generic of $P_\kappa$, conditions using
  different coordinates to choose between comparable nodes of one ground tree are incompatible, so there is an antichain of size $\aleph_2$. If the name uses
  only $P_i$, a lower bound must leave room for every $P_i$-generic trace on a model. There are uncountably many of these, and a fusion has countably many tasks.
  Patterns have only countably many traces. That is why conditional promises use $T_i$ and not $P_{i\kappa}$.
* *Targets $S$ for which $S\times P_{i\kappa}$ is ccc.* This would remove the permutations, but the same uncountable set of traces stops the fusion.

A possible saving that I did not work out: give up "no new reals", keep only properness, and preserve instead the Sacks property and enough of the ultrafilters
to keep $\mathfrak s=\aleph_2$. Towers would disappear. The second part needs a further property of the ultrafilters which the core does not state.

## 4. Lemma by lemma: `promises.md`

**Targets.** $S\times T$ is ccc iff $T$ (being ccc) forces $S$ to be ccc. A cofinal branch of a splitting tree gives an uncountable antichain. CORRECT.

**Room.** On each level of a cone of the promise take the least size of a set of nodes meeting every tuple. If no level has an infinite matching these are finite.
They do not decrease with the level, because a transversal projects to one. If they were unbounded, a level above countably many witnesses would have an infinite
value. So they are eventually a constant $b>0$. There are finitely many transversals of least size, by the search tree of depth $b$, and they project to each other. The
inverse limit of finite nonempty sets over $\omega_1$ is nonempty, and one of its $b$ threads is a cofinal branch of a factor, which $T$ excludes. CORRECT.

**R1 (density of marks).** The text takes disjoint tuples "for all active promises" but they must also avoid the old marks. *Repair:* start from
a tuple $w$ avoiding $a$ above all marks of $a$. Every tuple above $w$ avoids $a$. Apply the room lemma to the cone of $w$. Disjoint tuples stay disjoint on
going up, so one level $\gamma<\omega_1$ serves all countably many promises in every $T$-extension, by ccc. The new mark $x$ is chosen above $\gamma$ on an
extension of a node avoiding $a$. A tuple at $\gamma$ is spoiled only if it contains the ancestor of $x$ on level $\gamma$, hence at most one of the family.

**Avoidance.** I checked these points. (i) For nodes above all marks, "not marking the path" equals "incomparable with the marks". (ii) The obstruction is closed
downwards above the height bound. (iii) If the lemma fails, every sufficiently high restriction of the paths is in the obstruction, by elementarity of the
collapse extended by $t$. (iv) The tuples with unbounded extension form a pruned set, because levels are countable. (v) The new conditional promise has
room, since its members avoid $a$. (vi) A member $(r',v)$ of $E$ below the new condition, with $v$ in the region, has a tuple of the promise free of the marks of $r'$ above
them, and is itself a witness against that tuple. Only (iii) mentions the paths, so the paths need no upper bound, and they may come from different larger models. CORRECT.

**One model.** Tasks are pairs (dense set of the model, restriction of a pattern to the model) and pairs (promise, pattern on a cover which decides activation and
level $\delta$). Both sets are countable, by C2. The protected tuple on level $\delta$ stays free, so every active promise has room at $\delta$ under every pattern. CORRECT.

**R2 (towers).** Three points are only implied.
(a) The protected paths at a later interval lie in targets of the *first model of that interval*, not of $L_0$. The induction statement must be read for every interval.
(b) A path through the levels below $\delta_*$, cut at the height $\eta$ of an interval, is determined by its node on level $\eta$. This node is in the next model. The marks
chosen in the interval are below $\eta$, so the uncut path is avoided too.
(c) "There is a master for the interval, below $r$, with marks below $\eta$ and avoiding these nodes" quantifies over patterns on one countable cover and over dense
sets in the listed models. It is a statement about elements of the next model, so elementarity applies.

**R3 (uniform trace).** The lemma needs its hypotheses in this form: countably many larger collapses $\bar N$, each with an embedding of the fixed $\bar M$ which is the identity on
$\bar M\cap\omega_1=\delta$ and has the same old coordinates; and *each realization with collapse $\bar N$ has the level $\delta$ of every inner tree and
promise as computed in $\bar N$*. The last clause holds because $\delta\in\bar N$, level $\delta$ is countable, and each membership is decided by a countable antichain
of $T$ which lies in $\bar N$. Tasks for all $\bar N$ are then countably many conditions on one descending sequence in $\bar M$. In a given realization the union has room by
the tasks for its own picture. It decides the trace, by the dense sets "below $p$ or incompatible with $p$".

## 5. Lemma by lemma: `towers.md`

**System.** A fixed order which has reductions to an earlier fixed order keeps them in every larger model, so the embeddings stay complete. The restriction
$\pi(b\wedge e(d))=\pi(b)\wedge d$ gives literal projections, at successors through the first coordinate and in threads coordinate by coordinate. Mixing gives a thread at the cut where
it is made. Note that $H_\beta$ is **not** the countable-support iteration computed in $W_\kappa$. For example $H_\omega$ has no thread coded by a real outside $W_\omega$. So the theorems of
the library on `CSIterSpec` do not apply to $H_\kappa$ as it stands. CORRECT.

**Transfer.** If $q$ is a $T_i$-master over the old model, then after its generic the order $P_{ij}\times T_j$ is still ccc by C5. So any generic for it is generic over the countable
lifted model, and the factors commute. CORRECT.

**Tower assertion.** Successor cut: two-step composition in $W_\gamma[F_\alpha]$, then transfer. One model, countable cofinality: $q_n$ makes the lift by $F_{\eta_n}$ elementary. The
residual is met with $E$ under $t$. The literal projection $d$ lies in the smaller lift by commuting. The outer induction, *with starting cut $\eta_n$*, gives the next piece.

**R4.** (a) Uncountable cofinality. The two facts to state are: a condition of $H_\beta$ in the lifted model is in $H_\rho$ for some $\rho\in L\cap\beta$; and for each pair of names
in $L$, membership is decided by a countable antichain in $L$ of $P_{\alpha\beta}$, which lies in $P_{\alpha\rho}$ with $\rho\in L\cap\beta$, by C4. So the traces on the model of all its dense
sets are in $W_\sigma[F_\alpha]$. "There are $p',v$ in the lists with $(p',v)$ in the trace, $v\subseteq t$ and $p'\le p_n$" has the same truth value there and in the full extension.
(b) Limit towers. The projection of a master stays a master for traces contained in the smaller order. For a fixed full pattern $t$ let
$s=\bigvee\{h:(h,v)\in E\cap L_j,\ v\subseteq t\}$. Then $p'\le s$, because a condition compatible with some $(h,v)$ under $t$ has $v\subseteq t$. As $s$ belongs to the smaller algebra, $\pi p'\le s$.
(c) The induction must be on $\beta$, and for fixed $\beta$ on the length of the tower, for all $\alpha<\beta$ at once. The text does this.

**ccc of $T_\beta$.** From one-model masters with $\alpha=0$: every pattern extends over a cover of the model, so the trace of a maximal antichain on the model is predense, and
the antichain is countable. CORRECT.

**R5 (traces).** The arithmetic. For $\zeta\in M\cap\beta$ we have $\operatorname{otp}(M\cap\zeta)+1\le\operatorname{otp}(M\cap\beta)$. So each step costs at most
$\omega^{\operatorname{otp}(M\cap\beta)}$ models, and finitely many steps plus finitely many models cost less than $l(\beta)$. For $\beta=\gamma+1$ and $\alpha<\gamma$ one uses $s=l(\gamma)$, then
$N_s$ and $N_{s+1}$. The event $A_\eta(g,I)$ is a countable meet of Boolean values in $W_\eta$, so it exists.
The key fact $N_{s+1}^\gamma[F_\gamma]\cap W_\gamma=N_{s+1}^\gamma$ needs genericity over $N_{s+1}^\gamma$: a dense set in that model decides the old value of a name, and a condition of the
model in the generic does so with a value in the model. Since $k=F_\gamma\cap N^\gamma_s$ is a countable set of old elements, it is old by the induction hypothesis at $\gamma$. So it is one of the
countably many elements of $N_{s+1}^\gamma$. The set of possible $k$ is in $W_\gamma$, so the single trace is chosen in $W_\gamma$ too.
In the limit case $b_0=A_0$ and $b_{n+1}=A_{n+1}\wedge e(b_n)$ project correctly because $b_n\le A_n\le\pi A_{n+1}$. The thread is below each $p_n$, as $g_m$ contains the
projection of $p_m$ to $\eta_m$.
With these additions (12), (13) and "no new countable sequences" are correct. Taking $\alpha=0$ is legitimate, since the event for the trivial order is the unit.

## 6. Lemma by lemma: `alignment.md`

**Models.** Isomorphic countable models have the same height. The fixed surjections of $\omega_1$ onto $i<\kappa$ give $M\cap i=N\cap i$ for common $i$, pointwise fixed. The same holds for the dense subsets
of $P_i$ of size $\aleph_1$. So generics at a common cut correspond. CORRECT.

**R6 (single step).** Two points are missing. (a) If $S\in M$ and $h(S')=S$ for some $S'\in M$, then $S$ is common, hence fixed by $h$, hence $S'=S$. So marks of
the two unions on a common target come from the *same* moves. Any target of a promise of the first union which carries a mark of the second is common. (b) $h$ need not fix the
pattern coordinates in $M$. The restriction to $N$ of a pattern pulls back to a generic for the collapse of $M$, though not to an actual pattern. The avoidance lemma uses only the
former, so it applies to tasks carried over from $N$.

**(14).** At a successor cut $\beta=j+1$ the cut $j$ is common. At countable cofinality the least cofinal sequence is common. At uncountable cofinality below $\kappa$ both
models have the same supremum below $\beta$. The construction with variable next cuts is sound: each intermediate cut is reached after boundedly many nodes, and the
joins of the projections cohere. Passing from conditions to Boolean values uses only genericity under $a_\eta$. CORRECT.

**R7 (chain condition).** Apply the $\Delta$-system lemma to the models themselves, as countable subsets of $H(\theta)$, under CH in $W$. At the last cut the notes need the outside parts in
increasing order. *Repair:* they are pairwise disjoint and nonempty, so their minima $\delta_\xi$ are distinct and unbounded in $\kappa$. Thin so that
$\sup(M_\xi\cap\kappa)<\delta_\zeta$ for $\xi<\zeta$. Then $j_\xi<\delta_\zeta$.
$\delta_\xi$ has cofinality $\omega_1$: if it were a successor or of countable cofinality, it would be computed from common ordinals below it, so $\delta_\xi=\delta_\zeta$ would be in the root.
Now $v_\zeta=h(v_\xi)$ is a condition of $H_i$ with $i$ in the root. Compatible $q_\xi,q_\zeta$ exist by ccc of $P_\kappa$. (14) at the cut $i$ gives $w\le v_\xi,v_\zeta$. As
$w\le\pi_{\delta_\xi}p_\xi$, the meet $u=w\wedge p_\xi$ is nonzero, and it is in $H_{j_\xi}$. As $u\le v_\zeta\le\pi_{\delta_\zeta}p_\zeta$ and $j_\xi<\delta_\zeta$, $u$ is compatible with $p_\zeta$.
No alignment above $i$ is used. This is the point where CH fails in $W_\kappa$, and the argument does avoid it.

**Bounded presentations.** One fixed name for the tree and one condition have hereditary data of size $\le\aleph_1$, by the chain conditions. So one $\alpha<\kappa$ bounds all slots, including those in
promises. The truth of "is a promise" still depends on the whole preparation. The notes say so, and the next step respects it. CORRECT.

**R8 (permutations).** Let $\tau$ be a ground permutation of $\kappa$ fixing $\alpha$ pointwise. It acts on $A_\kappa$. If $G'=\tau G$, then $W[G']=W[G]$, $T_i^{G'}=\tau T_i^{G}$ for
$i\le\alpha$, and $P_i$ for $i\le\alpha$ is unchanged by C6. The class of targets, defined by "$S\times T_i$ is ccc", is the same set of trees. So relabelling patterns is an isomorphism of the two
versions of $R(T_i)$, and inductively of $H_i$ for $i\le\alpha$. Together with $\tau$ this is an automorphism $\tau^*$ of $A_\kappa*P_\alpha*H_\alpha$. It fixes $q$ and the name of $S$,
as all their slots are below $\alpha$.

The conclusion, in the order needed:
1. $q$ forces over the prefix that $S\times T_\alpha$ is not ccc. Otherwise an extension of $q$ makes $S$ a target at stage $\alpha$, and $R(T_\alpha)$ adds an uncountable antichain, which persists.
2. Some $q_1\le q$ names a ground set $X\subseteq[\alpha,\kappa)$ of size $\le\aleph_1$ with $S\times T_X$ not ccc. The prefix is $\kappa$-cc, so $\aleph_1$ coordinates have a cover of size $\aleph_1$.
3. Take $\tau$ with $\tau[X]\subseteq D$, the discrete coordinates above $\alpha$. Then $\tau^*q_1\le\tau^*q=q$, and it forces $S\times T_D$ not ccc.
4. $T_D$ is ccc there, as a factor of $T_\alpha$, so some $u\in T_D$ forces an uncountable antichain in $S$.
5. The map from $P_{\alpha\kappa}$ to its pattern on $D$ is a projection: a stronger pattern on $D$ only adds letters at new discrete coordinates. $P_{\alpha\kappa}$ commutes with $H_\alpha$. So below
   $\tau^*q_1\le q$ and $u$ the tree $S$ is not Souslin in the final model, against the choice of $q$.

Compatibility of $\tau^*q_1$ with $q_1$ is not needed.

## 7. The passages of the README

**R9.** The transfer of the values needs one line each.
* *Covering number, strong measure zero:* no new reals, so the same Borel codes and the same speeds.
* *$\mathfrak b,\mathfrak s$:* a family of $\aleph_1$ reals in the extension is, by the $\kappa$-chain condition, contained in an old set of size $\aleph_1$. So it is bounded, respectively not splitting,
  already in $W_\kappa$, by C7.
* *Powers:* $\aleph_3$ stays a cardinal by the chain condition and $\mathfrak c=\aleph_2$, so $2^{\aleph_1}\ge\aleph_3>\mathfrak c$. This excludes uncountable $Q$-sets, as a $Q$-set of
  size $\aleph_1$ gives $2^{\aleph_1}\le\mathfrak c$.
* *Collapse:* conditions of size $\le\aleph_1$, closed under descending sequences of length $\le\omega_1$. No new subsets of $\omega_1$, hence no new trees, branches or antichains.
  In Lean this is `realised_withoutTree_of_power` [read: `Forcing/PowerCollapse/Realised.lean`]. **So 2 plain S costs nothing once 2 power S is there.**

## 8. The shortest route to Lean that I see

The theorem of section 1 should be proved for an abstract structure with fields C1–C6. It is then independent of the core and can be done in parallel with it.

1. **Interface.** Patterns, covers, countably many traces, ccc of $T_i$ and of $P_{ij}\times T_j$, direct unions, discrete coordinates, action of permutations.
   Settle this first with whoever formalises `supports.md`.
2. **$R(T)$.** Extend `TreePoset` (13 files, 3675 lines). A conditional promise can be a set of triples (pattern, height, finite set of nodes), so that no $T$-names are needed
   in the definition. `Main`, `Fusion` and `Properness` keep their structure, with the extra parameter $t$. The two-model fusion `exists_master` already contains R6(a).
   Keep the library's form of room ("misses any finite set") instead of disjoint families. That replaces the transversal argument by the shorter `exists_avoids`.
3. **The system $H_i$.** This is the real cost. It is not a `CSIterSpec`, by section 5. I would represent $H_\beta$ by countable-support sequences of names in $W_\beta$ with the old
   names at successors, and not by threads of Boolean values. Operations like those in `NoNewReals/Base`, `Local`, `Mix` and `Glue` are then wanted again.
4. **Towers and traces.** Port `NoNewReals` (28 files, 6760 lines): `Chain`, `TreeChain`, `Fusion`, `Extension` match the tower assertion; `Info`, `Agree`, `Run`, `Complete`,
   `Single`, `Step`, `Limit` match the uniform trace. There the tower is indexed by the ordinals of the small model instead of $\omega^{\operatorname{otp}+1}$
   [read: headers of `Tower.lean`, `Step.lean`]. I expect the same to work here and to remove the ordinal arithmetic. I did not check it.
5. **Chain condition.** Port `ProperIteration/Frame`, `Master`, `ChainCondition` for proper cuts. The last cut (R7) is new, but short.
6. **Souslin's hypothesis.** R8. New; it needs automorphisms of the whole prefix, including names in $H_\alpha$. I rate this the second hardest item.
7. **Values and collapse.** R9 and `realised_withoutTree_of_power`.

**Before spending effort on 3–6,** somebody should try the missing statement of 3.3. If it is true, everything here is replaced by `exists_noTree` with one new iterand. The
rest of the proof is then the library's, and 2 power T gets simpler too. If it is false, the route above is the one to take.

**Order of risk.** The mathematics of this part is, in my reading, right. The risk is in formalising items 3 and 6, and in the core, which I did not check.

## 9. What I did not do

I did not check C1–C7. I did not verify any published theorem in print. Items marked [memory] are only used in the search for contradictions, not in a proof. I read the Lean statements and file headers
named above, not their proofs. I built nothing.

This report was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
