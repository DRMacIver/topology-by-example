# Nyikos–Soukup–Veličković, "Hereditary normality of γN-spaces" (1995): what it says about our questions

Source: P. Nyikos, L. Soukup, B. Veličković, *Hereditary normality of γN-spaces*, Topology and
its Applications 65 (1995) 9–19 (received 23 Nov 1992, revised 14 Oct 1993;
doi 10.1016/0166-8641(94)00004-M). Copy: `references/1-s2.0-016686419400004M-main.pdf`, 11 PDF pages,
printed page = PDF page + 8 (PDF 1 = p. 9). Bibliography id `nyikos-soukup-velickovic-1995`.
Everything below is in our own words; locators are printed pages.

Questions checked: `content/problems/franklin-rajagopalan-complete-normality.md` (and its sibling
on powers, and `nyikos-problem-1.md`).

## 1. Definitions (p. 11)

- A **γN-space** is a locally compact Hausdorff space with a countable dense set of isolated
  points (identified with N) whose complement is homeomorphic to ω₁ (abstract, p. 9; p. 11).
  Nothing else is required: not countable compactness, not first countability as a hypothesis
  (it follows: every point has a countable base), and the remainder is exactly ω₁.
- An **ω₁-tower** in the paper's sense (p. 11) is an ω₁-sequence (a_α) of infinite subsets of N,
  strictly increasing modulo finite (a_α ⊆* a_β with a_β \ a_α infinite for α < β). **No
  maximality is required**: the sequence may have an infinite set almost containing all of it
  (in the usual "decreasing" language: the complements may have an infinite pseudo-intersection).
- γ(A) (p. 11, and again p. 15): points N ∪ ω₁, naturals isolated, basic neighbourhoods of α
  the sets ((a_α \ a_ξ) \ [0, n]) ∪ (ξ, α] for ξ < α, n ∈ N. The paper states that γ(A) is a
  γN-space and that **every γN-space is γ(A) for some ω₁-tower A** (p. 11, no proof given).
  (Edge case: the paper's formula gives no neighbourhoods for α = 0; our definition allows
  γ = −1 with C₋₁ = ∅, which is the evident intended reading.)

### How our spaces fit (our own working; the topological facts used are Lean-proved)

- **Franklin–Rajagopalan space X, when 𝔱 = ℵ₁.** Then τ = ω₁. X is locally compact Hausdorff,
  N is open, dense and discrete, and the indices are a closed copy of the ordinal τ = ω₁ (all
  Lean: `Spaces/FranklinRajagopalan.lean`). So X **is a γN-space** directly from the definition.
  Concretely X = γ(A) with a_α = C_α (our C_α = N \ T_{α+1} is ⊆*-increasing with infinite
  differences, and our B(γ, α, F) are the paper's basic sets). Here A is a *maximal* ω₁-tower
  (property 4 on the space page).
- **X when 𝔱 > ℵ₁.** The remainder is τ > ω₁, so X is **not** a γN-space.
- **The initial part X₁ = N ∪ {indices < ω₁}** (`Wip/FranklinRajagopalanInitial.lean`). It is an
  open subspace of X (a basic set at α < ω₁ contains only indices ≤ α), so locally compact
  Hausdorff, with N dense and the indices a closed copy of ω₁ (Lean, Wip). So **X₁ is a
  γN-space in ZFC**, namely γ((C_α)_{α<ω₁}). When 𝔱 > ℵ₁ its tower is not maximal and X₁ is not
  countably compact (Lean, Wip) — the paper allows that.
- Since X₁ ⊆ X, complete normality of X implies that of X₁, which implies that some γN-space
  is hereditarily normal.

## 2. Results on hereditary normality (T₅ = hereditarily normal Hausdorff)

- **Theorem 1.1 (p. 13), OCA:** *no* γN-space is hereditarily normal. Universal over all
  γN-spaces. The OCA used is Todorčević's version (stated p. 12), which the paper says (p. 13)
  is consistent with ZFC + MA + 2^ℵ₀ = ℵ₂ and follows from PFA. Proof: a partition of a set of
  triples (a_ξ, a_η, a_μ) of the tower, viewed as points of the Cantor cube; an uncountable
  0-homogeneous set gives two separated sets A, B ⊆ ω₁ that cannot be separated.
- **Theorem 0.10 (p. 12, proved in Nyikos [12], sketched here), ZFC equivalence:** (a) every
  separable T₅ compact space is countably tight; (b) every free sequence in a separable T₅
  countably compact space is countable; (c) no separable T₅ countably compact space contains a
  copy of ω₁; (d) no γN-space is T₅. So under OCA, (c) holds too.
- **Earlier, p. 11:** Baumgartner and Nyikos independently found, **in ZFC**, an ω₁-tower A for
  which the subspace N ∪ {successor ordinals} of γ(A) is not normal (so γ(A) is not T₅). The
  paper gives no reference for this. Also p. 11: Nyikos [12] showed it consistent with
  MA + 2^ℵ₀ = ℵ₃ that *some* γ(A) is T₅; that construction does not work for 2^ℵ₀ = ℵ₂.
- **Theorem 0.6 (p. 11; proof §2, pp. 15–18):** if κ > ω₁ and κ^{<κ} = κ, there is a ccc forcing
  giving MA + 2^ℵ₀ = κ + "**there is** an ω₁-tower A with γ(A) T₅". Existential: one particular
  tower, a_ξ = b_ξ ∩ c with b a ground-model ω₁-tower and c a Cohen real (Lemma 2.2, p. 17; p. 18).
  With GCH in the ground model κ can be any regular cardinal ≥ ℵ₂ (p. 11).
- **Lemma 2.1 (p. 15), MA_ℵ₁:** for *every* ω₁-tower A, γ(A) is T₅ iff for every club C ⊆ ω₁
  the poset P(A, C) is ccc (equivalently σ-centred; equivalently γ(A) \ C has a coarser separable
  metrizable zero-dimensional topology). So under MA_ℵ₁, T₅-ness is a property of the individual
  tower, and different towers can differ.
- **Remarks, p. 16:** adding 𝔠 random reals to a model of "MA + some γN-space is T₅" destroys
  T₅-ness of γ(A) while keeping condition (b) of Lemma 2.1. The authors **do not know of a model
  with a T₅ γ(A) in which MA_ℵ₁ for σ-centred posets fails (i.e. with 𝔭 = ω₁)**, and they know
  every such model satisfies "𝔮 > ω₁" (their notation, explained in Nyikos [12]; not examined).
- **p. 17:** under CH no γN-space is T₅ (this is the Jones-type count: γ(A) is separable with a
  discrete subspace of size ℵ₁, so T₅ needs 2^ℵ₁ ≤ 2^ℵ₀; the paper just says CH "negates the
  existence"). PFA gives P(A, C) not even proper, so a model needs something like their forcing.
- **PFA consequences (p. 10, §1):** Theorem 0.1 every countably compact T₅ space is sequentially
  compact; Corollary 1.4 (p. 14) countable subsets of countably compact T₅ spaces have compact
  Fréchet–Urysohn closure; so separable countably compact T₅ spaces are compact (p. 10);
  Corollary 0.3 products of countably compact T₅ spaces are countably compact; Corollary 0.5 every
  locally compact, T₅, separable, first countable space of cardinality ℵ₁ is a normal Moore space.

Comparison with our Jones-type bound: we proved X T₅ ⇒ 2^𝔱 ≤ 𝔠 (and X₁ T₅ ⇒ 2^ℵ₁ ≤ 𝔠). The
paper's hypothesis OCA is strictly beyond this: OCA is consistent with MA + 𝔠 = ℵ₂, where
2^ℵ₁ = 𝔠 (and for X itself, MA + ¬CH already gives 𝔱 = 𝔠, so our bound already kills X there:
𝔭 = 𝔠 under MA, Handbook ch. 3 p. 127, and 𝔭 ≤ 𝔱, Handbook ch. 3 Theorem 3.1(a) p. 116).

## 3. Verdict

### The Franklin–Rajagopalan space X: (c)

Known to fail under more hypotheses than our own: under OCA (X contains the γN-space X₁;
Theorem 1.1), as well as whenever 𝔠 < 2^𝔱 (ours). Consistency of the positive answer is **not
addressed and not given by the paper**:
- The paper's T₅ model satisfies MA with 𝔠 ≥ ℵ₂, hence 𝔱 = 𝔠, hence X is not T₅ there by our
  own Lean result (𝔱 = 𝔠 ⇒ not completely normal), for every choice of tower.
- If 𝔱 = ℵ₁ then X is itself a γN-space and 𝔭 ≤ 𝔱 = ω₁; a model where X is T₅ would be exactly
  the kind of model (T₅ γ(A) with 𝔭 = ω₁) the authors say they do not know (p. 16).
- If 𝔱 > ℵ₁, X T₅ needs 2^𝔱 = 𝔠 (so 𝔱 < 𝔠) together with a T₅ γN-space (X₁) and ¬OCA.
So the question stays open, now known to need ¬OCA as well as 2^𝔱 = 𝔠. The paper does not pose
it (no mention of Franklin–Rajagopalan or of maximal towers), so `origin: here` stays.

Dependence on the tower: unknown for X. No model is known in which X is T₅ for any tower, so
nothing shows dependence; but by Lemma 2.1 T₅-ness of γ(A) under MA_ℵ₁ is a per-tower property,
so if a positive model is ever found the question should be stated "for some / for every tower".
The grid cell (franklin-rajagopalan-space, completely-normal) is unaffected: still `unknown`,
problem open.

### The initial part X₁ (not in content/; Wip only): independent, but tower-dependent

- ¬T₅ under OCA (Theorem 1.1), for every tower; ¬T₅ whenever 𝔠 < 2^ℵ₁ (ours, Lean in Wip).
- In the Theorem 0.6 model, *some* γN-space is T₅. Whether X₁ is depends on the tower: **our own
  unverified working**: in that model MA holds, so 𝔱 = 𝔠 is regular and any ω₁-tower (the
  paper's T₅ one, or the Baumgartner–Nyikos non-T₅ one) can be extended to a maximal tower of
  length 𝔠 = 𝔱 whose first ω₁ levels give back that ω₁-tower (transfinite recursion: at limit
  stages < 𝔠 take a pseudo-intersection, using 𝔭 = 𝔠; at successor stages split off the next
  set in an enumeration of [N]^ω to kill pseudo-intersections; at countable limit stages pick a
  set strictly between, which always exists). Then X₁ built from the first extension is T₅ and
  from the second is not.
- So for X₁: "for **some** tower of least length, X₁ is completely normal" is independent
  (OCA vs. the Theorem 0.6 model + our extension argument); "for **every** tower, X₁ is
  completely normal" fails in that model (Baumgartner–Nyikos + extension) and under OCA; whether
  it fails in ZFC depends on whether the Baumgartner–Nyikos tower (or some non-T₅ ω₁-tower) can
  always be extended to a maximal tower of length 𝔱 — not checked. **The question for X₁ "as
  posed" (fixed arbitrary tower) is ill-defined** and, if X₁ is promoted to content/, must be
  stated per tower or quantified.

## 4. Related questions

- **Nyikos's Problem 1** (ZFC example of a separable, first countable, countably compact,
  noncompact Hausdorff space): nothing new for the problem itself. Under PFA no such space is T₅
  (separable countably compact T₅ ⇒ compact, p. 10), so a ZFC example cannot in general be
  hereditarily normal. Theorem 0.10(c) under OCA: no separable T₅ countably compact space contains
  ω₁. Corollary 0.5 (PFA) concerns locally compact separable first countable T₅ spaces of size ℵ₁.
- **Products / powers (our second question):** Corollary 0.3 (PFA) products of countably compact
  T₅ spaces are countably compact; and p. 10–11 on the Scarborough–Stone problem. Nothing on
  normality of powers of the Franklin–Rajagopalan space; our power question is about normality,
  not T₅, and X^N is already not T₅ in ZFC. Not affected.
- **Almost disjoint families:** the "What we tried" reduction on our page (separating
  subfamilies of an almost disjoint family) is in the spirit of the p. 11 Baumgartner–Nyikos
  remark, which shows N ∪ successors can fail to be normal for a suitable ω₁-tower; it says
  nothing about towers coming from a tower of least length when 𝔱 = ℵ₁.
