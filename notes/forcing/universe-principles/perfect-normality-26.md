# Perfect normality 26: L fails in 4 Q S and 9 Q S (and in 4 plain S, 4 power S)
23 December 2026. PROVED HERE = mine, **no second reader**. 9, 12, 14, 15, 20, 22, 23 = parts of this series; check n = `perfect-normality-check-n.md`; [M] = `Forcing/FiniteNorm/Merge.lean`. w1, w2 = aleph1, aleph2 as ordinals.

## 0. Limits first, then the result
* **No second reader.** New are section 1 (the space) and section 3 (good families). All else is quoted: 14, 8.3 (check 20), 22, 1.1-1.6 and 1.8 as repaired in check 26, the Miller and Mathias cases of 20, 3.3(a) as repaired in check 25, 9, 2.2-2.3, 12, section 2, and the library's iterations.
* The 30 minutes on each side were not used: the realising side gave a proof after about 13 minutes. **The refuting side has no recorded minutes.** If section 1 falls, the question is not ready for a list of open questions.
* Part 20, 3.2 stays wrong as it is written. Section 1 replaces it by a different construction; 1.5 says why the two objections of check 25 do not apply.

**Theorem A (PROVED HERE; diamond and CH).** *Let (f_e), e<w1, be increasing mod finite and unbounded, each f_e strictly increasing. There are data K, T, N_e as in 9, 2.1 with (O^<w), (T5), (T7) such that in every extension with the same w1 in which (f_e) is still unbounded, (Ψ) of 14, 8.2 holds. So if (O^<w) holds there too, K is HL and not separable, and L fails.*
**Theorem B (PROVED HERE).** *The posets with good families (`Forcing/FiniteNorm`) keep (O^<w).*
**Theorem C (from A, B and the quoted results).** *Each of the rows 4 Q S, 9 Q S, 4 plain S, 4 power S has a universe in which L fails.*
So the answer to the question is yes: the space survives the coding posets Q_Y, the proper specialising posets Q'_S, Miller forcing and good families, in countable supports. The reason is that ~L is reduced to two statements which pass to limits: (O^<w), and "one old family of functions stays unbounded".

## 1. The space
**1.1 The data.** T_d=K_d=N_d=2^d for d<w. For w<=e<w1 there are, besides K_e, T_e: an infinite G_e⊆w, and for n∈G_e finite sets W_e(n)⊂e, P_e(n)⊆R_e(n)⊂T_e. Write R|γ for the set of restrictions to γ. Hypotheses:
 (1) W_e(n) increases with n, with union e; ∪P_e(n)=T_e; R_e(n)⊆P_e(n') for n<n' in G_e.
 (2) *Coherence.* If w<=γ∈W_e(n), then n∈G_γ, W_e(n)∩γ=W_γ(n), P_e(n)|γ⊆P_γ(n), R_e(n)|γ⊆R_γ(n).
 (3) *Witnesses.* For p∈P_e(n) and e'∈W_e(n) with e'+w<=e there is p'∈R_e(n) with p'|e'=p|e', p'=p on W_e(n), p'|(e'+w)≠p|(e'+w).
By (1), (2) G_e⊆\*G_γ for γ<e. (3) with (1) gives (T5) for T_e. The index n measures at once how much of e is fixed (W), and which nodes count as simple (P, R). (3) says: at the places n∈G_e, a simple node has simple neighbours at distance n. Outside G_e nothing is asked.

**1.2 Successor: N_e and level e+1.** Choose a_1<a_2<... in G_e and finite Φ_0⊆Φ_1⊆... in T_e. Φ_0={q_∅}, q_∅ given by bookkeeping, a_1 so large that q_∅∈P_e(a_1). Given a_j and Φ_{j-1}⊆P_e(a_j), let Φ_j be Φ_{j-1} together with one witness (3) in R_e(a_j) for each p∈Φ_{j-1} and each e'∈W_e(a_j), e'+w<=e. Then choose a_{j+1}∈G_e so large that **a_{j+1}>=f_e(a_j)** and, with B(q)={z∈K_e : z=q on W_e(a_{j+1})}, q∈Φ_j:
 the B(q) are disjoint and miss the first j members of T_e (in a fixed list) that are not in Φ_j; and for the first j pairs (e',w), w∈T_{e'}, w≠q|e', B(q) contains no z with z|e'=w (the set of these z is closed and q is not in it).
N_e is the set of z∈K_e such that for each j some q∈Φ_j agrees with z on W_e(a_{j+1}). It is closed; it contains all Φ_j, as new points agree with their parent on W_e(a_j); N_e∩T_e=∪Φ_j; no point is isolated (use e'=0 in (3)).
 (Ap) *each z∈N_e agrees on W_e(a_{j+1}) with a member of Φ_j.*
 (M+) *if z∈N_e and z|e'=u∈T_{e'}, there are q∈∪Φ_j with q|e'=u which agree with z on any given finite set.* For take q_j∈Φ_j as in (Ap); if q_j|e'≠u for a late j, then B(q_j)∌z.
Put G_{e+1}={a_j : j>=1}, W_{e+1}(a_j)=W_e(a_j)∪{e},
 P_{e+1}(a_j)={p⌢0 : p∈P_e(a_j)}∪{p⌢1 : p∈Φ_{j-1}}, R_{e+1}(a_j)={p⌢0 : p∈R_e(a_j)}∪{p⌢1 : p∈Φ_j}.
(1), (2) are clear. (3): for p⌢0 use (3) at e; for p⌢1, p∈Φ_{j-1}, the witness p' was put into Φ_j, so p'⌢1∈R_{e+1}(a_j), and both have the value 1 at e. (e'=e does not occur, as e+w>e+1.)

**1.3 Limit e (and e=w).** Take successor ordinals γ_0<γ_1<..., with limit e. (For e=w take γ_i finite and W_γ(n)=γ, P=R=T_γ=2^γ.) T_e is built by finitely many active branches at a time. At stage i the active branches form A_i, each with a node of T_{γ_i}. We shall have chosen n_i∈∩_{k<=i}G_{γ_k} so large that
 all nodes of A_i at level γ_i are in P_{γ_i}(n_i); γ_k∈W_{γ_i}(n_i) for k<i; n_{i-1}<n_i.
(Possible: G_{γ_i}⊆\*G_{γ_k}, and (1).) Put W_e(n_i)=W_{γ_i}(n_i) and P_e(n_i)=A_i. For p∈A_i and e'∈W_e(n_i), e'+w<=e, start a new branch r:
 *if e'+w<=γ_i*, from the witness for p|γ_i, e' in R_{γ_i}(n_i), given by (3) at γ_i;
 *if e'+w>γ_i*, from the node p|γ_i itself; p and r will be made different below e'+w (nodes split at unboundedly many levels below e'+w=γ_i+w, by the bookkeeping of the q_∅).
R_e(n_i) is A_i with these branches. Then start one more branch above the next node of T_{<e} in a list. Extend the finitely many nodes to distinct nodes, meeting the next dense sets for finite tuples as in 9, 3.1 (from the diamond guess E_e), then go up to a level γ_{i+1} above all of them, and choose n_{i+1}. G_e={n_i}.
(1): W_e(n_i)=W_{γ_i}(n_i)⊆W_{γ_i}(n_{i+1})=W_{γ_{i+1}}(n_{i+1})∩γ_i by (2) at γ_{i+1}, and in the same way the union is e. (2): if γ∈W_{γ_i}(n_i), then n_i∈G_γ, W_{γ_i}(n_i)∩γ=W_γ(n_i), P_e(n_i)|γ=(P_e(n_i)|γ_i)|γ⊆P_{γ_i}(n_i)|γ⊆P_γ(n_i), and the same for R. (3): r and p agree on W_e(n_i)⊂γ_i, and on e', and differ below e'+w.
**The places n_i are chosen after the branches.** So the coherence puts no condition on the branches, and genericity costs nothing.

**1.4 Properties in V.** (T5) see 1.1. (T7) as in 9, 3.1: at limits by induction and since each node has a member of T_e above it; for z=y⌢1, y∉T_e, by (M+). (O^<w) as in 9, 3.1, since it depends on the limit levels only. K is compact; x|c⌢0⌢0...∈K for x∈K; N_e≠∅. So K is not separable in any extension with the same w1 in which it is HL (check 20, section 4).

**1.5 Proof of Theorem A.** Let V' be as stated, w<=δ<w1, x:Z_δ→[δ]^{<w} in V'. For e>δ take α_j:=W_e(a_{j+1}) as "the finite set after Φ_j"; by (Ap) the fact in 14, 8.1 holds: if a∩e⊆α_j, σ has domain a, dom ρ⊆α_j and Φ_j∩[ρ]⊆[σ], then N_e∩[ρ]⊆[σ].
For n∈G_δ let g(n) be the least n'∈G_δ such that W_δ(n') contains x(Θ,m,θ) for all Θ⊆R_δ(n), m<=n, and θ among the first n members of δ. Extend g to an increasing function on w.
Let e>δ not escape x, by ρ, m, θ. For all large j we have δ∈W_e(a_j), dom ρ⊆α_j, m<=a_j, θ among the first a_j. By (2) Φ_j|δ⊆R_e(a_j)|δ⊆**R_δ(a_j)** and α_j∩δ=**W_δ(a_{j+1})**. Not escaping means that x((Φ_j∩[ρ])|δ,m,θ)⊆δ is not contained in α_j. So a_{j+1}<g(a_j) for all j>=j_e.
Suppose that uncountably many e do this. For uncountably many of them j_e=j\* and a^e_{j\*}=a\* are the same. Then a^e_j<=H(j):=g^{(j-j\*)}(a\*) for j>=j\*, and f_e(j)<=f_e(a^e_j)<=a^e_{j+1}<=H(j+1). So these f_e, and hence all f_e, are bounded mod finite. Contradiction. So (Ψ) holds. With (O^<w), 14, 8.3 (n=0) gives HL. QED
*Remark.* By 14, 8.3 also no Aronszajn tree of V' is rigid for K.
*Check 25, reading A (new points must have a small index, so that they repeat):* there the bound for the index at step k was k, while the distance was f_e(k-1). Here the bound R_δ(a_j) belongs to the distance a_j, and (3) says that such points exist. *Reading B and 20, 3.1 (Miller's real beats the space):* the argument there uses that the next index is far above the last distance. Here index and distance are the same number a_j, and only the step from a_j to a_{j+1} is large.
*Why (Lim) of 23, 1.2 is no longer needed:* the aleph1 many functions of 23, 1.2 are now all controlled by (f_e), and that this family stays unbounded concerns one function at a time.
*Does it prove too much?* It gives nothing if b>aleph1, as it must (dominating reals destroy (Ψ), 14, 8.8). For cells with b>aleph1 it says nothing. The tree T of K may become special: (O^<w) allows it.

## 2. Which posets keep the two hypotheses
| poset | (O^<w) | (f_e) unbounded |
|---|---|---|
| σ-closed, 𝔸 of 12, section 2 | check 25, principle; 12, 2.4 | no new reals |
| Q'_S, S without uncountable chains | 22, 1.5 (check 26) | bounding |
| Q_Y | 22, 1.8 as repaired in check 26 | bounding |
| Miller forcing | 20, 3.3(a) as repaired in check 25 | almost bounding, see below |
| good families | **Theorem B** | almost bounding (`Bounding.lean`, `fkPoset_almostBounding`) |
| limits, countable supports | 9, 2.3 | `unbounded_iteration` in `Unbounded.lean`, with (f_e) cofinal in w^w∩V |

*Miller forcing is almost bounding:* for a name f and p, look at all conditions obtained by finitely many choices "splitting node, one of its infinitely many successors, a number k, an extension deciding f(k)", one such extension fixed for each choice. Number the pairs (history, successor); g(k) is the largest value decided with this k for a pair of number <=k. Given an infinite A, use for each pair a k∈A not below its number, larger than those before. This is 15, 2.5(c).

## 3. Good families keep (O^<w)
**3.1 The poset splits.** Let 𝔾 be the set of good sets Z, Z'<=\*Z if almost all members of Z' contain a member of Z. 𝔾 is σ-closed: take finite families F_n, of norm n and beyond n, whose members contain members of Z_0,...,Z_n. Let 𝒢 be generic, and
 ℋ = the set of C⊆[w]^{<w}\{∅} such that for some Z∈𝒢 almost all members of Z contain a member of C.
P_ℋ: conditions are sets p of finite sets with a member st(p) of which all are end-extensions, such that for each s∈p {u : min u>max s, s∪u∈p}∈ℋ; q<=p iff q⊆p.
**The library's poset is dense in 𝔾\*P_ℋ.** (Z,S) goes to (Z,S): by `FCond.step` each set of steps is hit by almost all z∈Z. The order is the same (`FLe`: Z'<=\*Z and S'⊆S). Conversely let (Z,p) be a condition with p decided (𝔾 adds no reals). For each s∈p some Z_s∈𝒢 shows that the set of steps at s is in ℋ. A common lower bound Z' of Z and the Z_s in 𝒢 makes (Z',p) a condition of the library.
𝔾 keeps (O^<w). So it is enough to treat P_ℋ over V[𝒢]. There, by genericity:
 (H1) supersets, and {u∈C : min u>=k}, of members C are members; every countable subset of ℋ is served by *one* Z∈𝒢;
 (H2) if C∪C'∈ℋ, then C∈ℋ or C'∈ℋ (colour the members of Z; one step of the norm);
 (H3) if B∈ℋ and C_u∈ℋ for u∈B, then {u∪u' : u∈B, u'∈C_u, min u'>max u}∈ℋ (`Good.merge` in [M]; the good set found there is <=\*Z).

**3.2 Lemma.** *Let p∈P_ℋ and let D be a set of nodes of p. Put C(s)={u : s∪u∈p, s∪u∈D}, D^+={s∈p : C(s)∈ℋ}. If st(p)∉D^+, then q={s∈p\D^+ : s⊇st(p)} is a condition with the stem of p.*
Proof. Let s∈p and B={u : s∪u∈D^+}∈ℋ. For u∈B, u'∈C(s∪u) we have s∪u∪u'∈D, so u∪u'∈C(s). By (H3) C(s)∈ℋ, so s∈D^+. So for s∈q the steps to D^+ are not in ℋ, and by (H2) the steps to p\D^+ are. QED
*Consequence (near extensions).* For Δ open and dense and D={s∈p : some r<=p[s] with stem s is in Δ}, all s∈p are in D^+: otherwise take q for p[s]; some r<=q is in Δ, and so is r[v] for each v∈r; so the steps of r at st(r) are in C(st(r)), and st(r)∈D^+, a contradiction.

**3.3 Fusion.** Let N be a countable elementary submodel, p∈N. A state is (t,r), r∈N, st(r)=t. Suppose that countably many tasks are given and that for each state and task there is C∈ℋ (perhaps not in N), and for u∈C a condition r_u∈N, r_u<=r[t∪u], st(r_u)=t∪u. *Then there is q<=p with st(q)=st(p) such that below q the states of depth n that have done the n-th task are predense.*
Proof. By (H1) and density there are Z∈𝒢 and disjoint intervals I_0<I_1<... such that each member of Z lies in one I_k, and for each of the countably many C in question almost all members of Z contain a member of C. Start with (st(p),p). From a state (t,r) of depth n go, for each late enough z∈Z, with I_k beyond t, to one u⊆z in the C of (t,r) and the n-th task, and to the state (t∪u,r_u). As each u lies in one I_k, a node determines its history. The nodes obtained form q; each set of steps contains the chosen u for almost all z∈Z, so it is in ℋ; and q[t]⊆r for each state (t,r). A condition below q has nodes of every depth. QED
With 3.2 for the dense sets of N, P_ℋ is proper (the library has this anyway).

**3.4 Proof of Theorem B.** Work in V[𝒢], (O^<w) holds. Let Ė∈N be a name of a subset of Ob(u⃗), δ=N∩w1, t⃗∈T_δ^m above u⃗, (t,r) a state. In N let F be the set of (s,o), s∈r, such that some r'<=r[s] with stem s forces o∈Ė. For a tuple v⃗ of height d let s be *v⃗-good* if some (s,o)∈F has ht(o)<=d and o→v⃗.
By 9, 2.2, applied to the set of the (v⃗,a) with a⊇a_o for such a witness o: whether s is v⃗-good depends, for ht(v⃗)>=δ, on v⃗|δ only, with witnesses in N. So by elementarity there is for each s∈r a c_s<w1 such that for ht(v⃗)>=c_s it depends on v⃗|c_s only; (c_s) can be taken in N, and r is countable; so c=sup c_s<δ serves all s. **So the set D of t⃗-good nodes s∈r is in N,** being defined from r, Ė, t⃗|c; and D^+∈N.
*Case t∈D^+.* For u∈C(t) there are o\*∈N with (t∪u,o\*)∈F, o\*→t⃗, and r_u∈N, r_u<=r[t∪u] with stem t∪u, r_u⊩o\*∈Ė. So the task is done with C=C(t).
*Case t∉D^+.* Replace r by the q∈N of 3.2, with stem t. *No r'<=q forces into Ė an o with ht(o)>=δ, r⃗_o|δ=t⃗.* Otherwise let s=st(r'). For each step u of r', r'[s∪u] shows (s∪u,o)∈F, and by 9, 2.2 for {o' : (s∪u,o')∈F}∈N there is o\*∈N in this set with o\*→o, so o\*→t⃗. So s∪u∈D for all steps u of r' at s, C(s)∈ℋ, s∈D^+, but s∈q. Contradiction.
Now apply 3.3 with the tasks (Ė,t⃗), Ė∈N, t⃗∈T_δ^m, and the dense sets of N. The q obtained is N-generic and forces for each Ė∈N: if o∈Ė has ht(o)>=δ, then some o\*∈Ė of height <δ has o\*→r⃗_o|δ, so o\*→o. An uncountable Ė has such an o. This is (O^m). QED
*This is the argument of 22, 1.4 with ℋ in place of "probability >=1/2".* It uses (H1)-(H3) only, so it serves every poset of this kind, also those of 15, section 2.

## 4. Theorem C
**Ground model.** L; for 4 power (and plain) add aleph3 subsets of w1 by countable conditions. This is σ-closed, so the data of Theorem A for a scale (f_e) of L keep (O^<w), and (f_e) stays a scale. CH and GCH below aleph1 as the library wants.
**Iteration.** Countable supports, length w2, alternating cofinally often (this is 22, 1.7 with the space replaced):
* *9 Q:* Q_Y; Miller forcing; Q'_S for all Aronszajn trees S, by bookkeeping (2^{aleph1}=aleph2 at the stages);
* *4 Q:* Q_Y; good families; Q'_S as before;
* *4 power:* good families; 𝔸 and then Q'_S for the generic tree S=𝔸.
**~L.** By section 2 (O^<w) and "(f_e) unbounded" hold at all stages and in the last model. By Theorem A L fails.
**SH.** A Souslin tree of the last model is one at a stage of CH, and it is made special (22, 1.7; check 26 confirms this part).
**Cardinals.** As in 22, 1.7, whose value part check 26 has read: b=aleph1, since (f_e) stays unbounded. cov(M)=aleph1 by localisation: 22, 1.6 for Q'_S, the library for Q_Y, Miller forcing and good families. In 4 good families add unsplit reals cofinally often: s=c=aleph2, so d, non(M)>aleph1. In 9 Q Miller forcing gives d=aleph2, Q_Y gives non(M)=aleph2, and s=aleph1 by `CreatureModel/LocalTests`, which serves every proper bounding poset. The Q-set in 4 Q, 9 Q: as in the library; it needs localisation at the stages only. In 4 power 2^{aleph1}=aleph3>c, so there is no uncountable Q-set.
**4 plain.** Collapse 2^{aleph1} to aleph2 after 4 power by partial functions of size <=aleph1 (12, 2.8). No new w1-sequences, so ~L, SH, the cardinals and "no uncountable Q-set" stay. QED

**Values** (not entered; for the coordinator after a second reading; N and K are left out):
4 Q S: ~BN, ~X, ~D, ~C, ~Hu, Me, ~R, M, ~E, ~Z, O, ~Pa, ~Co, ~L. 9 Q S: the same with D. 4 plain S: as 4 Q S with E. 4 power S: as 4 plain S with X.
~Z: b=aleph1 gives an uncountable set of strong measure zero (MEMORY, Rothberger).

## 5. For the second reader, in order of risk
1. 1.3: that n_i can be chosen after the branches, and (2), (3) for R_e(n_i), in particular the second kind of new branch.
2. 1.5: Φ_j|δ⊆R_δ(a_j) and α_j∩δ=W_δ(a_{j+1}) for the *same* sequence (a_j) for all δ; g depends on x, δ only.
3. 1.2: (M+), and N_e∩T_e=∪Φ_j.
4. 3.1: density in 𝔾\*P_ℋ, and (H3) from `Good.merge`.
5. 3.4: one c for all s∈r; the use of 9, 2.2 for pairs (v⃗,a).
6. Whether 22, 1.5 and 1.8 use of K only (O^<w), (T5), (T7). I read them so (22, 1.5 states it).
7. Section 4 rests on check 26 for everything about cardinals and SH.

## 6. What the tables had, and what was tried first
*Neighbours* (`values-perfect-normality.yaml`): 9 plain S, 9 power S have ~L by finite supports with (Ψ) and random reals at the end (14, section 11); this cannot give a Q-set. 9 Q T, 4 Q T have ~L because of a Souslin tree. 3 Q S has ~L with finite supports (18, section 1), which give cov(M)>aleph1. 11 (plain, power, Q) S has ~L with countable supports and bounding posets, through (M). 4 Q S, 4 plain S, 4 power S, 9 Q S had no value of L.
*Attempts in this session before section 1:*
* *Finite supports after all.* Cofinality of the length above w1 gives cov(M)>aleph1; length of cofinality w1 gives a nonmeagre set of size aleph1. Both are excluded in cells 4, 9.
* *(Lim) as a covering property.* The traces N_e|δ should form a set with Menger's property. At the final stage every set of size aleph1<d has it, but at the stages CH holds; for a limit one condition must serve all e, and a single step leaves uncountably many e untreated. *This led to sets concentrated on a countable set, whose definition is about one function, and so to section 1.*
* *N_e with finite traces N_e|γ for γ<e.* Excluded by the following.

**Lemma (PROVED HERE; extends 23, 1.3).** *Let K be HL, and suppose that for uncountably many e there are unboundedly many γ<e such that N_e|γ has an isolated point. Then there is a Souslin tree.* Proof. Choose such e in increasing order, each with γ_e above all e' chosen before, q_e isolated in N_e|γ_e and U_e clopen with U_e∩N_e|γ_e={q_e}. Let C_e={z∈K : z|γ_e∈U_e, z(e)=1}≠∅; all its points restrict to q_e. For e'<e, C_{e'} depends on coordinates <=e'<γ_e only, so C_e⊆C_{e'} or C_e∩C_{e'}=∅; and C_e≠C_{e'}, as C_{e'} has a point which is 0 from e'+1 on. So these sets form a tree under ⊇. K is ccc, so there is no uncountable antichain; an uncountable chain would be a strictly decreasing w1-sequence of closed sets. QED In the space of section 1 the traces are perfect by (3).

**The refuting side** is answered by Theorem C, if it stands. No time was spent on it.

## 7. Times (`date`, UTC)
| what | start | end |
|---|---|---|
| reading (tables, checks 25 and 26) | 06:08:51 | 06:12:22 |
| approach 1, realise: finite supports, covering property, finite traces, then sections 1, 3 (reading of 14, 15, 20, 22, 23 included) | 06:12:22 | 06:25:03 |
| approach 2, refute | not begun | |
| writing | 06:25:03 | 06:26:37 |
| rereading of all proofs against the definitions, small corrections | 06:26:37 | 06:27:58 |

`date` was run at 06:15:44, 06:21:05 and 06:24:05 between, but not at the borders of the single attempts. No builds, no git changes, no literature search, no entry in a values file, no other file changed.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
