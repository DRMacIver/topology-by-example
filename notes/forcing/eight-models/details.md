# Details for the eight capture models

These are arguments which the other notes on the [eight capture models](README.md) use without writing them out, and some additions. All eight models are
[proved in Lean](lean.md); the notes are the written account of the ideas.

## One random real makes the splitting number small

The [one-random-real construction](one-random.md) uses special words and the lists of the iteration. For $\mathfrak s=\aleph_1$ alone much less is enough.

**Proposition A.** *If cov(M) = ℵ₁, then after adding one random real 𝔰 = 𝔱 = cov(M) = ℵ₁.*

*Proof.* Let $h(n)=4(n+1)^4$. There is $F\subseteq\omega^\omega$ of size ℵ₁ such that for all sets $S(n)$ with $|S(n)|\le h(n)$ some $f\in F$
has $f(n)\notin S(n)$ eventually (`exists_avoiding_words` in `Theorems/StrongMeasureZeroAvoidance.lean`; for width $(n+1)^2$ this is Theorem 1.3 of Bartoszyński, Rosłanowski and Shelah, arXiv math/9406229).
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

So a model of $\operatorname{cov}(\mathcal M)=\aleph_1<\mathfrak b$, $\mathfrak c=\aleph_2$, with an uncountable strong measure zero set, an uncountable $Q$-set and a Souslin
tree gives 6 $Q$ T by one random real, whatever $\mathfrak s$ is in it. This does not settle the rows without a Souslin tree: I know no proof that one random real preserves
Souslin's hypothesis over 2 $Q$ S. (Laver's theorem over $\mathrm{MA}(\aleph_1)$ is `randomPoset_not_existsBinarySouslinTreeIn`, but $\mathrm{MA}(\aleph_1)$ fails there.)

## Why there is no Cohen real

The attack to fear is this: a point $u$ of $U$ codes a total table into a dense set $E$, so that it replies to every string at once. In an ultrafilter tree the replies of the at most
$n$ competitors on a list delay it by at most $n$ rounds, each bounded by one ground function, and the length $d(n)$ is beyond all that when $d$ is fast. So the generic would be
Cohen over $V$ if for each dense open $E$ in $V$ some $u\in U$ coded a total table into $E$. Localization excludes this: one ground sequence of narrow lists contains the finite
pieces of the tables coded by all $u\in U$, eventually, and in $V$ one can choose $E$ avoiding all pieces on the lists. So localization of $U$ is exactly what keeps Cohen reals
away, and it has to be recovered at every cut and at every new speed. A new speed $d$ does no harm: localization is applied only to answers in the fixed alphabets, never to $u\restriction d(n)$ itself.

## Along the iteration

Here L_D is the order of ultrafilter trees, h and t are patterns of guides, and "=*" is equality up to finitely many places.

**Borel choices** ([guides](guides.md#borel-choices)). State what is retained. After the step for j, the auxiliary filter problem for (a, y) contains, for *all* patterns with at most j outside vertices whose last one is y
and with arbitrary constants from D, the request {d : c(z, y -> d) = c(z, y)}. After replacing y by d a cell may contain a new constant d and a last vertex y' < y.
The requests for (a, y') include it, because all constants of D are allowed. The number of new outside vertices in the cells drops at each replacement, so the process ends.
The test and its complement are applied to the statement "this meet of old requests and cells *with these labels* is positive"; the labels are unchanged by the replacement.

**P_delta x Z is ccc** ([supports](supports.md#the-chain-condition-with-uncountable-guide-alphabets)), for countable guide alphabets. The initial forcing is trivial, so two conditions of P_delta whose patterns agree on the overlap are compatible,
by intersecting entries. So p -> pattern(p) maps incompatible conditions to incompatible ones, and (p, z) -> (pattern(p), z) does the same for the product with Z. As T_0 x Z is ccc,
so is P_delta x Z. This fails for Theta_(i,n) with n > 0, where it is not claimed.
With Z = S a Souslin tree, P forces S ccc.

**Countable alphabets: a proof without generic patterns.** If all guides are stems, so that the alphabets are countable, the limit theorems need neither generics of T, nor ranks, nor an induction
over limits for the chain condition. Everything takes place in the one model W, and of the patterns only the following is used: Z × T is ccc in W. Here T is the set of patterns on countable subsets of `κ`, and `P_k`
is the order at the cut k.

* **Chain condition.** `p ↦ (initial part, pattern)` sends incompatible conditions to incompatible conditions, so `P_k`, and also
  `{(s,t) : s ∈ P_k, t ∈ T with domain in [k,κ)}`, is ccc because `Z × T` is.
* **Pure decisions.** `PT(i,k)`: for every `U ∈ W`, `U ⊆ P_k × T_[k,κ)`, the pairs
  `(s,t) ∈ P_i × T_[i,κ)` for which there is `q ∈ P_k` with `q↾i = s`, the pattern of `q` on `[i,k)` contained in `t`,
  and `(q, t↾[k,κ))` in the downward closure of `U` or incompatible with all of `U`, are dense.
  - `PT(i,j)` and `PT(j,k)` give `PT(i,k)`: choose a countable maximal antichain of pairs `(s_m,t_m)` below the
    given pair, extend `t` over all `dom t_m`; those `s_m` with `t_m ⊆ t` are predense; mix.
  - Uncountable cofinality: a countable predense subset of `U ∪ U^⊥` lies at an earlier cut.
  - Countable cofinality `i_n → k`: `V⁺_n`, `V⁻_n` := pairs at `i_n` with a direct witness for `U`, `U^⊥`. By mixing,
    a pair at `i_n` below which `V⁺_n ∪ V⁻_n` is not dense below any condition has a pure extension to `i_{n+1}` with the same property.
    Dependent choice in `W` gives a condition `q` with pattern inside one fixed pattern on a countable domain (the
    union of the countable supports; this replaces the generic `h`). `q` has an extension in `U ∪ U^⊥`, whose
    pattern differs from that fixed pattern in finitely many places, so it is a direct witness at a late cut: contradiction.

**Lists** ([supports](supports.md#lists-along-the-iteration)). (a) K_(m-1) is a name at the cut i_(m-1). On the segment from i_(m-1) to i_m one imposes *together* f_m(k) = f_(m-1)(k) for k < K_(m-1), and f_m(k) in L_(m,m-1)(k)
for all k. This is a finite meet of matching witnesses once K_(m-1) is decided by the prefix. (b) For K_(m-1) <= k < K_m and all m' > m we have k < K_(m'-1), hence f_(m')(k) = f_m(k), hence f(k) = f_m(k). The
alphabets of the codes of lists grow by one exponential for each segment. So the induction hypothesis must be for all r at once; it is.

**Coordinate tests** ([extensions](extensions.md#models-and-generic-objects)). The recursion that reads "r is in the generic" goes from names at a coordinate to conditions with smaller coordinates, with countably many successors each time. It is well founded since ordinals
decrease, so its rank is countable and the reading is Borel. At a limit, a condition p which passes all tests is in G: take q in G below p or incompatible with p. If incompatible, let j be a cut above the finitely many
discrepancies of the two guides. The restrictions to j are in G_j by induction, hence compatible, and the tails can be intersected. So p and q are compatible, a contradiction.

**Order of proof** ([extensions](extensions.md)). To avoid a circle, prove at each cut in this order: (i) chain condition, pure truth, lists for all n; (ii) complete embeddings, using only (i) and earlier cuts; (iii) induced genericity;
(iv) the extension property; (v) section property and localization; (vi) quotient lemma; (vii) the choice of D and its lifts.
The section property at a successor or limit uses only (iii), (iv) and the hitting sets of *earlier* cuts, so the order works.

**Section property at limits** ([extensions](extensions.md#limit-verification)). Let F_i(x, y) = 1 say that a pure condition on [i, delta) with pattern t forces B(x, y). Let D_i be a countable hitting set for F_i in W_i, and D a countable set in W containing all D_i, for i in M.
Suppose p forces B(x, y) and "not B(x, d)" for all d in D outside x. Choose i in M above the discrepancies of p and t on M. If F_i(x, y) = 0 then, *because pure truth decides*, a pure condition with pattern t forces the negation, and it is compatible
with p; contradiction. So F_i(x, y) = 1, and there is d in D_i outside x with F_i(x, d) = 1. Its witness is compatible with p; contradiction. The first case is where pure decision is used.

## The coding alphabet and the choice rule

**The list request** ([coding](coding.md#the-list-request)). $D$ is closed under exceptional indices of the retained sequences, while those
sequences depend on $F\subseteq D$. The order of choices is this:

1. For every finite $F\subseteq\omega_1$, every pattern $P$ and every $q$, fix the Borel retained sequence $R(P,F,q)$. It is defined without
   mentioning $D$ or $L$.
2. For each $(P,F,q)$ let $c(P,F,q)$ be the countable set of indices not eventually avoiding the localized union of its exceptional sets.
3. Put $D_0=\varnothing$, $D_{r+1}=D_r\cup\bigcup\{c(P,F,q):F\in[D_r]^{<\omega}\}$, $D=\bigcup_rD_r$. This is countable.
4. Define $L$ from the countably many $(P,F)$ with $F\in[D]^{<\omega}$.
5. Given a pattern, parameters $Y$ and any finite $G\subseteq\omega_1$, put $F=G\cap D$. Choose $q$ with $c_q$ past the threshold for
   $(P,F,Y)$. The letters of $R(P,F,q)(Y)$ satisfy the pattern together with (1): below $c_q$ by the imposed equalities, from $c_q$ on by the list.
   The columns of $G\setminus D$ eventually avoid its exceptional sets and are distinct, so (4) and conditioning give largeness on $B_G$.

**Guides for an order of additional vertices** ([choosing a step](extensions.md#choosing-a-step)): which $z_0$ is used, and why the request is Borel. Let $M$ contain the code of $R$, and let $z_0\in U^k$ have distinct entries outside $M$ with
$\{u:R(u,z_0)\}$ positive. The request is: for $u$ with distinct entries, disjoint from the countable set $(U\cap M)\cup z_0$ and with $R(u,z_0)$, the set
$R(u,\cdot)$. Its hypothesis is Borel, because only countably many points are excluded. For finitely many such $u$, let $w$ list their distinct entries.
The joint test $\bigwedge_aR(u^a,z)$ is a Borel test in $(w,z)$ with code in $M$, true at $(w,z_0)$, whose entries are distinct and outside $M$. Statement 3 with
first tuple $w$ makes its $z$-section positive. In the lift the guide contains $R(u,\cdot)$ on the Boolean value of $\{u:R(u,z_0)\}$, which is positive.
In cell 6 the code of $R$ belongs to every good model containing the index of the guide, so the later sign requests treat it as an earlier request.

## The mixed iteration as a general theorem

The notes [promises](promises.md), [towers](towers.md) and [alignment](alignment.md) use only the following about the iteration.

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

Vertices, guides, lists and $\Theta_{i,n}$ are not used otherwise. So this part proves for any iteration with C1–C6:
*there is an order over $W_\kappa$ which is $\kappa$-cc, adds no countable sequences of ordinals and leaves no Souslin tree.*

**Density of marks** ([promises](promises.md#room-for-new-marks)). The disjoint tuples for the active promises must also avoid the old marks. Start from
a tuple $w$ avoiding $a$ above all marks of $a$. Every tuple above $w$ avoids $a$. Apply the room lemma to the cone of $w$. Disjoint tuples stay disjoint on
going up, so one level $\gamma<\omega_1$ serves all countably many promises in every $T$-extension, by ccc. The new mark $x$ is chosen above $\gamma$ on an
extension of a node avoiding $a$. A tuple at $\gamma$ is spoiled only if it contains the ancestor of $x$ on level $\gamma$, hence at most one of the family.

**Avoiding paths** ([promises](promises.md#avoiding-finitely-many-paths)). (i) For nodes above all marks, "not marking the path" equals "incomparable with the marks". (ii) The obstruction is closed
downwards above the height bound. (iii) If the lemma fails, every sufficiently high restriction of the paths is in the obstruction, by elementarity of the
collapse extended by $t$. (iv) The tuples with unbounded extension form a pruned set, because levels are countable. (v) The new conditional promise has
room, since its members avoid $a$. (vi) A member $(r',v)$ of $E$ below the new condition, with $v$ in the region, has a tuple of the promise free of the marks of $r'$ above
them, and is itself a witness against that tuple. Only (iii) mentions the paths, so the paths need no upper bound, and they may come from different larger models.

**Masters for towers** ([promises](promises.md#masters-for-towers)).
(a) The protected paths at a later interval lie in targets of the *first model of that interval*, not of $L_0$. The induction statement is for every interval.
(b) A path through the levels below $\delta_*$, cut at the height $\eta$ of an interval, is determined by its node on level $\eta$. This node is in the next model. The marks
chosen in the interval are below $\eta$, so the uncut path is avoided too.
(c) "There is a master for the interval, below $r$, with marks below $\eta$ and avoiding these nodes" quantifies over patterns on one countable cover and over dense
sets in the listed models. It is a statement about elements of the next model, so elementarity applies.

**The uniform trace** ([promises](promises.md#a-uniform-trace-for-one-model)). The lemma needs its hypotheses in this form: countably many larger collapses $\bar N$, each with an embedding of the fixed $\bar M$ which is the identity on
$\bar M\cap\omega_1=\delta$ and has the same old coordinates; and *each realization with collapse $\bar N$ has the level $\delta$ of every inner tree and
promise as computed in $\bar N$*. The last clause holds because $\delta\in\bar N$, level $\delta$ is countable, and each membership is decided by a countable antichain
of $T$ which lies in $\bar N$. Tasks for all $\bar N$ are then countably many conditions on one descending sequence in $\bar M$. In a given realization the union has room by
the tasks for its own picture. It decides the trace, by the dense sets "below $p$ or incompatible with $p$".

**The two systems** ([towers](towers.md#the-two-systems)). A fixed order which has reductions to an earlier fixed order keeps them in every larger model, so the embeddings stay complete. The restriction
$\pi(b\wedge e(d))=\pi(b)\wedge d$ gives literal projections, at successors through the first coordinate and in threads coordinate by coordinate. Mixing gives a thread at the cut where
it is made. Note that $H_\beta$ is **not** the countable-support iteration computed in $W_\kappa$. For example $H_\omega$ has no thread coded by a real outside $W_\omega$. So the theorems of
the library on `CSIterSpec` do not apply to $H_\kappa$ as it stands.

**The tower assertion** ([towers](towers.md#the-tower-assertion)). (a) Uncountable cofinality. The two facts to state are: a condition of $H_\beta$ in the lifted model is in $H_\rho$ for some $\rho\in L\cap\beta$; and for each pair of names
in $L$, membership is decided by a countable antichain in $L$ of $P_{\alpha\beta}$, which lies in $P_{\alpha\rho}$ with $\rho\in L\cap\beta$, by C4. So the traces on the model of all its dense
sets are in $W_\sigma[F_\alpha]$. "There are $p',v$ in the lists with $(p',v)$ in the trace, $v\subseteq t$ and $p'\le p_n$" has the same truth value there and in the full extension.
(b) Limit towers. The projection of a master stays a master for traces contained in the smaller order. For a fixed full pattern $t$ let
$s=\bigvee\{h:(h,v)\in E\cap L_j,\ v\subseteq t\}$. Then $p'\le s$, because a condition compatible with some $(h,v)$ under $t$ has $v\subseteq t$. As $s$ belongs to the smaller algebra, $\pi p'\le s$.
(c) The induction must be on $\beta$, and for fixed $\beta$ on the length of the tower, for all $\alpha<\beta$ at once.

**Traces** ([towers](towers.md#deciding-a-trace-without-adding-countable-sequences)). The arithmetic: for $\zeta\in M\cap\beta$ we have $\operatorname{otp}(M\cap\zeta)+1\le\operatorname{otp}(M\cap\beta)$. So each step costs at most
$\omega^{\operatorname{otp}(M\cap\beta)}$ models, and finitely many steps plus finitely many models cost less than $l(\beta)$. For $\beta=\gamma+1$ and $\alpha<\gamma$ one uses $s=l(\gamma)$, then
$N_s$ and $N_{s+1}$. The event $A_\eta(g,I)$ is a countable meet of Boolean values in $W_\eta$, so it exists.
The key fact $N_{s+1}^\gamma[F_\gamma]\cap W_\gamma=N_{s+1}^\gamma$ needs genericity over $N_{s+1}^\gamma$: a dense set in that model decides the old value of a name, and a condition of the
model in the generic does so with a value in the model. Since $k=F_\gamma\cap N^\gamma_s$ is a countable set of old elements, it is old by the induction hypothesis at $\gamma$. So it is one of the
countably many elements of $N_{s+1}^\gamma$. The set of possible $k$ is in $W_\gamma$, so the single trace is chosen in $W_\gamma$ too.
In the limit case $b_0=A_0$ and $b_{n+1}=A_{n+1}\wedge e(b_n)$ project correctly because $b_n\le A_n\le\pi A_{n+1}$. The thread is below each $p_n$, as $g_m$ contains the
projection of $p_m$ to $\eta_m$.
Taking $\alpha=0$ is legitimate, since the event for the trivial order is the unit.

**A single step with two aligned models** ([alignment](alignment.md#a-single-antichain-step)). (a) If $S\in M$ and $h(S')=S$ for some $S'\in M$, then $S$ is common, hence fixed by $h$, hence $S'=S$. So marks of
the two unions on a common target come from the *same* moves. Any target of a promise of the first union which carries a mark of the second is common. (b) $h$ need not fix the
pattern coordinates in $M$. The restriction to $N$ of a pattern pulls back to a generic for the collapse of $M$, though not to an actual pattern. The avoidance lemma uses only the
former, so it applies to tasks carried over from $N$.

**The assertion (14) on an interval** ([alignment](alignment.md#the-assertion-on-an-interval)). At a successor cut $\beta=j+1$ the cut $j$ is common. At countable cofinality the least cofinal sequence is common. At uncountable cofinality below $\kappa$ both
models have the same supremum below $\beta$. The construction with variable next cuts is sound: each intermediate cut is reached after boundedly many nodes, and the
joins of the projections cohere. Passing from conditions to Boolean values uses only genericity under $a_\eta$.

**The $\aleph_2$-chain condition** ([alignment](alignment.md#the-aleph_2-chain-condition)). Apply the $\Delta$-system lemma to the models themselves, as countable subsets of $H(\theta)$, under CH in $W$. At the last cut the outside parts have to be in
increasing order. They are pairwise disjoint and nonempty, so their minima $\delta_\xi$ are distinct and unbounded in $\kappa$. Thin so that
$\sup(M_\xi\cap\kappa)<\delta_\zeta$ for $\xi<\zeta$. Then $j_\xi<\delta_\zeta$.
$\delta_\xi$ has cofinality $\omega_1$: if it were a successor or of countable cofinality, it would be computed from common ordinals below it, so $\delta_\xi=\delta_\zeta$ would be in the root.
Now $v_\zeta=h(v_\xi)$ is a condition of $H_i$ with $i$ in the root. Compatible $q_\xi,q_\zeta$ exist by ccc of $P_\kappa$. (14) at the cut $i$ gives $w\le v_\xi,v_\zeta$. As
$w\le\pi_{\delta_\xi}p_\xi$, the meet $u=w\wedge p_\xi$ is nonzero, and it is in $H_{j_\xi}$. As $u\le v_\zeta\le\pi_{\delta_\zeta}p_\zeta$ and $j_\xi<\delta_\zeta$, $u$ is compatible with $p_\zeta$.
No alignment above $i$ is used. This is the point where CH fails in $W_\kappa$.

**Permutations** ([alignment](alignment.md#permuting-the-remaining-coordinates)). Let $\tau$ be a ground permutation of $\kappa$ fixing $\alpha$ pointwise. It acts on $A_\kappa$. If $G'=\tau G$, then $W[G']=W[G]$, $T_i^{G'}=\tau T_i^{G}$ for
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

**Values after the mixed iteration** ([overview](README.md#the-two-further-operations)).
* *Covering number, strong measure zero:* no new reals, so the same Borel codes and the same speeds.
* *$\mathfrak b,\mathfrak s$:* a family of $\aleph_1$ reals in the extension is, by the $\kappa$-chain condition, contained in an old set of size $\aleph_1$. So it is bounded, respectively not splitting,
  already in $W_\kappa$, by C7.
* *Powers:* $\aleph_3$ stays a cardinal by the chain condition and $\mathfrak c=\aleph_2$, so $2^{\aleph_1}\ge\aleph_3>\mathfrak c$. This excludes uncountable $Q$-sets, as a $Q$-set of
  size $\aleph_1$ gives $2^{\aleph_1}\le\mathfrak c$.
* *Collapse:* conditions of size $\le\aleph_1$, closed under descending sequences of length $\le\omega_1$. No new subsets of $\omega_1$, hence no new trees, branches or antichains.
  In Lean this is `realised_withoutTree_of_power` (`Forcing/PowerCollapse/Realised.lean`).

This note was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
