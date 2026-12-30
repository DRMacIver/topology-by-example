# Is there a uniquely homogeneous Lipham space?

> Working notebook from the Lipham spaces programme (December 2026), kept as a record of the
> informal mathematics behind the open problems it led to. Claims marked "checked" were written
> out in full by the author; none has had an independent check or a Lean formalisation unless
> it says so. See [the programme note](../vl-programme.md).

**Update, 2026-12-27.** The [seed construction](../../deferred-proofs/seed-diagonal.md)
proves Lemma U, a version of Lemma V for monotone admissibility of whole
cosets, and the corresponding reduction in ZFC. Separately, the
[coordinate argument](../../deferred-proofs/boolean-lipham.md) gives a
uniquely homogeneous Lipham space under $\operatorname{cov}(\mathcal M)=\mathfrak c$,
in particular under CH. A ZFC example was formalised later, in `OpenProblems/Resolved/TbeOp11259.lean`.
The following is the earlier working notebook.

**Status (stage 2, 2026-12-18): not settled.** The best informal results are two ZFC lemmas (U, V). Together
they reduce the question to building a biconnected Boolean group by a recursion with one extra property,
"monotone admissibility" (M). The two candidate frameworks for biconnected groups each fail (M) or its
metrizable analogue for an identified reason (§5). Below, "checked" means that I wrote out the argument in
full in this session. "Recall" means memory or search snippets only. No independent check has been done.

Definitions used: `TopologyByExample.UniquelyHomogeneousSpace X` (Theorems/HomeomorphismGroupProperties.lean:95)
is `∀ x y, ∃! h : X ≃ₜ X, h x = y`. Lipham means T1, nondegenerate, `BiconnectedSpace`, and
`¬ HasDispersionPoint`.

---------------------------------------------------------------------------------------------------

## 1. Literature

Network: WebSearch works, but WebFetch was refused (DNS) for staff.fnwi.uva.nl, portal.mardi4nfdi.de and
www.ams.org. So everything below comes from search snippets or from memory.

* Arhangel'skii and van Mill, "On uniquely homogeneous spaces, I", J. Math. Soc. Japan 64 (2012) 903–926.
  The snippet says: "all uniquely homogeneous spaces are connected" (hypotheses not seen; presumably
  nontrivial with more than two points, probably Tychonoff). It characterises the uniquely homogeneous
  semitopological and quasitopological groups. It introduces 2-flexibility and skew-2-flexibility. It
  builds "a large family of uniquely homogeneous spaces whose only continuous maps are trivial".
  (Snippet, not verified.)
* "On uniquely homogeneous spaces, II", Houston J. Math. 40 (2014): a uniquely homogeneous separable
  metrizable space that is abelian but not Boolean. (Snippet. Its group structure cannot be a topological
  group: see C1 in `remaining.md`.)
* Open, according to the snippet: whether a nontrivial Polish uniquely homogeneous space exists.
* van Mill, "A topological group having no homeomorphisms other than translations" (Trans. AMS 1983; the
  library's `van-mill-1983-translations`). The diagonalisation is formalised in
  `lean/TopologyByExample/Spaces/VanMill/Construction.lean`. Also recalled, not checked: van Mill, "A
  uniquely homogeneous space need not be a topological group", Fund. Math. (mid-1980s).
* Burgess (1955) asked whether a nontrivial uniquely homogeneous space exists (snippet).
* Biconnected or widely connected *groups*: Swingle, "Widely connected and biconnected semigroups", and a
  companion "The existence of widely connected and biconnected semigroups", Proc. AMS 11 (1960) 243–254.
  I could not see their contents. Lipham's papers (bucket-handle widely connected sets, arXiv 1608.00292;
  "Dispersion points and rational curves", arXiv 1904.04463) concern spaces, not groups. **I found
  nothing on connected or biconnected uniquely homogeneous spaces beyond the "connected" theorem above.**
* In the library: `biconnected-plane-power-group` (Deklan Webster, ZFC) is a biconnected Hausdorff
  topological ℚ-vector group, dense in (ℝ²)^I with |I| = 𝔠. With
  `content/theorems/homogeneous-has-dispersion-point-t1-implies-subsingleton.md` it is a **homogeneous
  Lipham space in ZFC**. It is not uniquely homogeneous, because x ↦ −x is a homeomorphism fixing 0.

---------------------------------------------------------------------------------------------------

## 2. Lemma U (ZFC; checked). Displacement into a small set forces translations, using connectedness only.

**Statement.** Let H be an abelian topological group that is connected and functionally Hausdorff.
Suppose that for every homeomorphism h of H there is S ⊆ H with |S| < 𝔠 such that, for every x, either
h(x) ∈ S or h(x) − x ∈ S. Then every homeomorphism of H is a translation, and H is uniquely homogeneous.

**Proof.** Put D = h⁻¹(S). Then |D| ≤ |S|, since h is injective. Put φ(x) = h(x) − x. It is continuous.
For x ∉ D we have h(x) ∉ S, so φ(x) ∈ S. Hence φ(H) ⊆ S ∪ φ(D), which has size below 𝔠. The set φ(H)
is connected. If it contained a ≠ b, a continuous g : H → ℝ with g(a) ≠ g(b) would map φ(H) onto a
connected subset of ℝ with two values, so |φ(H)| ≥ 𝔠. Hence φ ≡ c and h(x) = x + c.
Every translation is a homeomorphism, so translation by y − x carries x to y. If h(x) = y and h is
translation by c, then c = y − x. So the homeomorphism is unique. ∎

*Remark.* This removes the "deletion" hypothesis (`del`: complements of small sets are dense and
preconnected) from `TopologyByExample.VanMill.extend_of_small`
(Spaces/VanMill/Construction.lean:37) in the bijective case. That hypothesis was what forced local
connectedness, the rectangle argument, in van Mill's group, and B1/L4 make local connectedness
incompatible with biconnectedness. **So biconnectedness is no obstruction at this step.** If the
topological group is Hausdorff, unique homogeneity forces it to be Boolean (C1: inversion is a
homeomorphism fixing 0).

**Lean.** About 60–80 lines. Copy `extend_of_small`, replace `del` by `[PreconnectedSpace H]` and
functional Hausdorffness (or a `T35`/`CompletelyRegular` instance), and reuse its private
`large_connected` cardinality lemma. Then build the `UniquelyHomogeneousSpace` instance from
translations, following `VanMill.translations` (LeafBundle028).

---------------------------------------------------------------------------------------------------

## 3. Lemma V (ZFC; checked). Van Mill's diagonal step, coded by a dense seed, with an admissibility
constraint.

Setting: G is a Hausdorff Boolean topological group (no countability assumption), and D ⊆ G is
countable. A recursion of length 𝔠 builds subgroups D ⊆ H₀ ⊆ H₁ ⊆ … with |H_γ| < 𝔠 and keep-out
sets V_γ with |V_γ| < 𝔠 and H_γ ∩ V_γ = ∅. The final group is H = ⋃ H_γ, and D is dense in H.

*Codes.* A code is a map u : D → G with range in some H_β. There are at most |H_β|^ℵ₀ ≤ 𝔠 codes for
each β. Bookkeeping with a pairing π : 𝔠 × 𝔠 → 𝔠 satisfying π(β, ξ) ≥ β handles each code at some
stage γ ≥ β. Define g_u(x) as the limit in G of u(d) as d → x with d ∈ D, when this limit exists. If h
is a continuous self-map of H and u = h|D, then g_u(x) = h(x) for every x ∈ H. Indeed D is dense in H,
h is continuous at x, and G is Hausdorff.
*Step at stage γ, for code u.* Let B = H_γ and T = {x : g_u(x) is defined, g_u(x) ∉ B, g_u(x) + x ∉ B}.
Suppose that every x ∈ Adm_γ ∖ (B + V_γ) may be adjoined at stage γ. If such an x lies in T, adjoin it
and reserve v = g_u(x). Then v ∉ B + {0, x}, which is the new subgroup. If v were h(x) for some
homeomorphism h with h|D = u, we would have h(x) ∈ H, which the reservation prevents. Otherwise put
S = B ∪ g_u[B]. This set has size below 𝔠.
*Conclusion,* under the hypotheses
* **(M) monotone admissibility:** H ∖ H_γ ⊆ Adm_γ for every γ, and
* **(K) keep-out tolerance:** every other task of the recursion can still be carried out while also
  avoiding a set H_δ + V_δ of size below 𝔠.

In the second case, take any y ∈ H. If y ∈ H_γ, then h(y) ∈ S. If y ∉ H_γ, then y ∈ Adm_γ by (M). Also
y ∉ B + V_γ, because y ∈ H and H ∩ (B + V_γ) = ∅. So y ∉ T, since otherwise we would have taken the first
case for some such point. Hence h(y) ∈ B or h(y) + y ∈ B. Every homeomorphism h of H has u = h|D handled
at some stage. So H satisfies the hypothesis of Lemma U.
(The first case needs a candidate in T ∩ Adm_γ ∖ (B + V_γ). If that set is empty, the second case applies
as just argued.)

Van Mill's original has Adm_γ = G, so (M) is trivial. His coding by closed graphs needs second
countability, and the seed coding above replaces it. Lean template:
`TopologyByExample.VanMill` §Diagonal (`Stage`, `Good`, `Settles`, `run`, Construction.lean:111–330).
The seed coding is new, roughly 250–400 lines.

### Theorem R (ZFC reduction; checked given U and V)
Suppose that some recursion as above produces a biconnected, functionally Hausdorff Boolean subgroup H
of a Boolean topological group G, with |H| = 𝔠, a countable dense seed, and properties (M) and (K).
Then there is a uniquely homogeneous Lipham space. It is Hausdorff, a Boolean topological group, and has
no dispersion point by homogeneity.

---------------------------------------------------------------------------------------------------

## 4. Where a biconnected Boolean group could come from

### 4a. A Boolean version of Webster's plane-power framework (ZFC, non-metrizable)
The framework (`Spaces/BiconnectedGroups/Recursion.lean`, `Example.lean`; `Supply.exists_group`) is
abstract. It needs a topological ℚ-vector group X, a continuous f : X → ℝ (the "parabola"), coordinates
indexed by I with |I| = 𝔠, each carrying a colouring of the seed and four sign requests
(stage, element-code, sign), and the properties `Fresh`, `Honours`, `Rich`, `Trace` and `WallDense`. A
request constrains one specified element (by code) on 𝔠 coordinates. So the ℚ-scaling is used only for
convenience, and a Boolean version (span over 𝔽₂, X = the measure algebra E with f a continuous
function of the measure, say) looks plausible. *Expected, not checked.*

**Obstruction to (M).** At stage γ, a candidate must honour the requests that name stage γ, on all but
countably many coordinates. An element added at a later stage δ honours the requests naming δ instead,
so it is not in Adm_γ. Hence (M) fails. Three repairs were tried, and all fail:
* *Labels instead of stages*, with requests keyed by a continuous label of the element. At one coordinate
  infinitely many elements x + h of a batch would have to honour signs simultaneously. Their values h_i
  are dense in X, so both sides of {f = 0} would have to be dense open. That is impossible.
* *Countable determination of codes*: show that T is determined by countably many coordinates, then move a
  future element of T into Adm_γ by changing coordinates off that set. This fails because g_u, a limit
  along a countable dense D ⊆ X^I, depends on all coordinates.
* *G_δ-density of H*: this would make continuous maps depend on countably many coordinates. It
  contradicts `Trace`, which allows only seed points on the walls.

### 4b. CH, metrizable (Miller/Lipham route)
Here G is a Polish Boolean group, and codes are closed graphs as in van Mill. The trouble is the density
mechanism for connected sets (Miller's composants: nondegenerate connected subsets are dense, so they
cross every local curve J_α):
* A translation-invariant composant structure would consist of the cosets of a subgroup P. It needs an
  "indecomposable" G, and compact connected abelian groups are divisible (recall; standard). So a compact
  ambient cannot be Boolean.
* Pulling the apparatus back along a non-homomorphic continuous π : G → K (K the bucket handle) gives the
  density argument, provided π|H is injective and π(H) meets each composant once. That much is checked:
  π(C) is connected and nondegenerate, so it is dense, and Miller's trace argument then gives
  biconnectedness. But the forbidden sets h + π⁻¹(N) (for h ∈ H_γ) are uncontrolled translates. Showing
  that every separator of G missing H_γ still has admissible points, which is what connectedness needs,
  is the missing lemma. In this route (M) is not the problem: forbidden sets are translates of fixed
  closed sets whose trace on H lies in H_γ, so T ∩ Adm_γ = ∅ implies T ∩ H ⊆ H_γ, as in §3.
* Note: biconnectedness by separators forces H ∖ (seed) to be disconnected. So the property "removing
  fewer than 𝔠 points keeps H connected", which van Mill uses, must fail. Lemma U is what makes this
  harmless.

---------------------------------------------------------------------------------------------------

## 5. Precise obstruction (summary)

Lemmas U and V show that unique homogeneity costs nothing beyond connectedness, once a recursion can
diagonalise against codes. What is missing is **one** of the following:
1. a framework for biconnected Boolean groups whose admissible sets are monotone (M). In Webster's
   framework the obstruction is the stage-indexed sign requests (§4a);
2. under CH, in a Polish Boolean group, a separator lemma: "every closed separator of G missing H_γ
   meets G ∖ ⋃_{h ∈ H_γ} (h + F) for the countably many forbidden closed sets F". Here the forbidden sets
   are the pull-backs of composants and local curves (§4b). A natural test case is G = E × E or E^ℕ, with
   π factoring through one coordinate.

I see no route to a NO answer. Every ZFC obstruction in the library (B1–B3, L4, generic points) concerns
local orderability, local connectedness or filter traces, and none of them excludes a non-locally-connected
Boolean group.

**A first test of route 2 fails (checked, informal).** Take G = E × E with π(x, y) = π₀(x). All the
forbidden sets are then cylinders F × E, where F is a countable union of closed sets in the first factor.
A separator of the form F' × E with F' ⊆ F separating E is not ruled out: (E ∖ F) × E need not be
connected, because horizontal lines are cut by F × {y}. So the separator lemma for E × E reduces to the
same lemma in E. Products in the free coordinates do not help when π factors through a coordinate. The
lemma must use how π₀ interacts with translations of E itself.

## 6. Resume here
* Next: route 2 needs a π₀ : E → K that is "translation-generic", meaning that for h ≠ 0 the sets
  h + π₀⁻¹(J) cut every π₀-fibre in a small set. Alternatively, find an indecomposable-like Boolean
  Polish group directly. Either is a genuinely new idea and not a routine step.
* Independent check needed: Lemmas U and V, and the pull-back density claim in §4b.
* Lean now (small model): Lemma U (60–80 lines). Lemma V (250–400) is worthwhile only once a
  construction exists.

This notebook was written by Claude (Anthropic's AI model) and updated by Codex
(OpenAI's AI model) working under the direction of David R. MacIver.
