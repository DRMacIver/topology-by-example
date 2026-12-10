/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Topology.Instances.ZMod
public import TopologyByExample.OpenProblems.QagtPartQ2
public import TopologyByExample.Theorems.PolishSpacesCore

/-!
# The image of a Dugundji compactum under a quotient map `G → G/H` need not be Dugundji

We disprove `QagtPartQ2.ArhangelskiiQuotientImageDugundjiCompact`, the question whether, for a
Hausdorff topological group `G`, a compact subgroup `H` and the quotient map `q : G → G/H`, the
image `q(F)` of every Dugundji compactum `F ⊆ G` is a Dugundji compactum. Here a compact
Hausdorff space is Dugundji when it is an absolute extensor for compact spaces of covering
dimension zero.

## Construction

Let `C₂` be the group of order two, `I = ℝ` and `J = (I ⊕ I) ⊕ 1`. Take `G = C₂ ^ J`, a compact
Hausdorff topological group, `H` the subgroup of functions trivial on `I ⊕ I` (of order two),
`Q = C₂ ^ (I ⊕ I)` and `q : G → Q` the restriction map. It is continuous and has a continuous
section, so it is a quotient map, and its fibres are the cosets of `H`.

Let `F` consist of the `g ∈ G` with `g(*) = 1` that are trivial on the right copy of `I`, together
with those with `g(*) ≠ 1` that are trivial on the left copy.

* In a space of covering dimension zero two disjoint closed sets are separated by a clopen set:
  a refinement of order at most one of the cover by their complements consists of pairwise
  disjoint, hence clopen, sets, and the union of those meeting the first set separates them.
  Extending coordinatewise, every cube `C₂ ^ K` is Dugundji.
* `F` is a retract of `G` (trivialise the right or the left copy according to the value at `*`),
  so `F` is Dugundji.
* `q(F)` is the set `W` of points of `Q` trivial on one of the two copies. If `W` were Dugundji, the
  identity of `W` would extend to a retraction `r : Q → W`, since `Q` has covering dimension zero.
  Let `aᵢ` and `bⱼ` be the points of `Q` that are non-trivial only at the left coordinate `i`,
  respectively the right coordinate `j`. By continuity of `r` at `aᵢ ∈ W` there is a finite set
  `Sᵢ` of coordinates such that `r(x)` is non-trivial at the left coordinate `i` whenever `x`
  agrees with `aᵢ` on `Sᵢ`; similarly `Tⱼ` for `bⱼ`. As `I` is uncountable, some right coordinate
  `j` lies outside `S_{e(n)}` for every `n`, where `e : ℕ → I` is injective, and then some
  `i = e(n)` has its left coordinate outside the finite set `Tⱼ`. The point `aᵢ bⱼ` then agrees
  with `aᵢ` on `Sᵢ` and with `bⱼ` on `Tⱼ`, so `r(aᵢ bⱼ)` is non-trivial on both copies, and is not
  in `W`.

## References and sources

* A. V. Arhangel'skii, *Coset spaces, algebraically structured mappings, and problems on
  homogeneity, 1*, Questions and Answers in General Topology 35 (2017), Problem 5.2, p. 96
  (read).

The answer is elementary for the question as printed (here `H` has order two). No published
source recording it was found. The construction was proposed by an AI model (OpenAI's Codex,
GPT-6.2 Astra) asked for help on this problem, and checked by the agents and by Lean; the
presentation (cube retract, clopen separation) is the agents' own. Not claimed as new (it may
well be known); not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2421

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ2

/-! ### Clopen separation in spaces of covering dimension zero -/

/-- In a space of covering dimension `0`, two disjoint closed sets are separated by a clopen
set. -/
theorem exists_isClopen_of_coveringDimLe_zero {Z : Type*} [TopologicalSpace Z]
    (hZ : CoveringDimLe 0 Z) {A B : Set Z} (hA : IsClosed A) (hB : IsClosed B)
    (hAB : Disjoint A B) : ∃ O : Set Z, IsClopen O ∧ A ⊆ O ∧ Disjoint O B := by
  classical
  obtain ⟨m, V, hV, hcov, hord⟩ := hZ 2 ![Aᶜ, Bᶜ]
    (fun i ↦ by fin_cases i <;> simp [hA.isOpen_compl, hB.isOpen_compl])
    (by
      refine eq_univ_of_forall fun x ↦ ?_
      by_cases hx : x ∈ A
      · exact mem_iUnion.2 ⟨1, by simpa using disjoint_left.1 hAB hx⟩
      · exact mem_iUnion.2 ⟨0, by simpa using hx⟩)
  have hdisj : ∀ x j j', x ∈ V j → x ∈ V j' → j = j' := fun x _ _ hj hj' ↦
    (Set.ncard_le_one_iff (toFinite _)).1 (hord x) hj hj'
  have hcov' : ∀ x, ∃ j, x ∈ V j := fun x ↦ mem_iUnion.1 (hcov ▸ mem_univ x)
  -- The members of the refinement are pairwise disjoint and cover, hence clopen.
  have hclopen : ∀ j, IsClopen (V j) := by
    intro j
    refine ⟨?_, (hV j).1⟩
    have : (V j)ᶜ = ⋃ j' ∈ ({j}ᶜ : Set (Fin m)), V j' := by
      ext x
      simp only [mem_compl_iff, mem_iUnion, mem_singleton_iff, exists_prop]
      constructor
      · intro hx
        obtain ⟨j', hj'⟩ := hcov' x
        exact ⟨j', fun h ↦ hx (h ▸ hj'), hj'⟩
      · rintro ⟨j', hne, hj'⟩ hx
        exact hne (hdisj x j' j hj' hx)
    rw [← isOpen_compl_iff, this]
    exact isOpen_biUnion fun j' _ ↦ (hV j').1
  refine ⟨⋃ j, if (V j ∩ A).Nonempty then V j else ∅,
    isClopen_iUnion_of_finite fun j ↦ ?_, fun x hx ↦ ?_, disjoint_left.2 fun x hx hxB ↦ ?_⟩
  · split_ifs
    · exact hclopen j
    · exact isClopen_empty
  · obtain ⟨j, hj⟩ := hcov' x
    exact mem_iUnion.2 ⟨j, by rw [ite_eq_left ⟨x, hj, hx⟩]; exact hj⟩
  · obtain ⟨j, hj⟩ := mem_iUnion.1 hx
    split_ifs at hj with hne
    · obtain ⟨y, hyV, hyA⟩ := hne
      obtain ⟨i, hi⟩ := (hV j).2
      fin_cases i
      · exact (by simpa using hi : V j ⊆ Aᶜ) hyV hyA
      · exact (by simpa using hi : V j ⊆ Bᶜ) hj hxB
    · exact hj

/-! ### Cubes over the group of order two -/

/-- The group of order two, written multiplicatively, with the discrete topology. -/
abbrev C2 := Multiplicative (ZMod 2)

/-- The non-identity element of `C2`. -/
def u : C2 := Multiplicative.ofAdd 1

/-- Every element of `C2` is `1` or `u`. -/
theorem c2_cases (m : C2) : m = 1 ∨ m = u := by
  revert m
  decide

/-- The element `u` is not the identity. -/
theorem u_ne_one : u ≠ 1 := by
  decide

/-- Cubes `K → C2` are absolute extensors for spaces of covering dimension `0`. -/
theorem cube_extend {K Z : Type*} [TopologicalSpace Z] (hZ : CoveringDimLe 0 Z) {C : Set Z}
    (hC : IsClosed C) (f : C → K → C2) (hf : Continuous f) :
    ∃ g : Z → K → C2, Continuous g ∧ ∀ c : C, g c = f c := by
  classical
  have hcl : ∀ (k : K) (m : C2), IsClosed (((↑) : C → Z) '' {c | f c k = m}) := fun k _ ↦
    hC.isClosedEmbedding_subtypeVal.isClosedMap _
      (isClosed_singleton.preimage ((continuous_apply k).comp hf))
  have hsep : ∀ k, ∃ O : Set Z, IsClopen O ∧ ((↑) : C → Z) '' {c | f c k = u} ⊆ O ∧
      Disjoint O (((↑) : C → Z) '' {c | f c k = 1}) := fun k ↦
    exists_isClopen_of_coveringDimLe_zero hZ (hcl k u) (hcl k 1) (by
      refine disjoint_left.2 ?_
      rintro _ ⟨c, hc, rfl⟩ ⟨c', hc', hcc'⟩
      rw [Subtype.val_injective hcc'] at hc'
      exact u_ne_one (hc.symm.trans hc'))
  choose O hO hAO hOB using hsep
  refine ⟨fun z k ↦ if z ∈ O k then u else 1, continuous_pi fun k ↦ ?_,
    fun c ↦ funext fun k ↦ ?_⟩
  · exact continuous_const.if (fun a ha ↦ by simp [(hO k).frontier_eq] at ha) continuous_const
  · change (if (c : Z) ∈ O k then u else 1) = f c k
    rcases c2_cases (f c k) with h | h
    · rw [ite_eq_right fun hc ↦ disjoint_left.1 (hOB k) hc ⟨c, h, rfl⟩, h]
    · rw [ite_eq_left (hAO k ⟨c, h, rfl⟩), h]

/-- Every open set of a cube `ι → C2` containing `f` contains all the points agreeing with `f` on
some finite set of coordinates. -/
theorem exists_finset_of_isOpen {ι : Type*} {U : Set (ι → C2)} (hU : IsOpen U) {f : ι → C2}
    (hf : f ∈ U) : ∃ S : Finset ι, ∀ x : ι → C2, (∀ s ∈ S, x s = f s) → x ∈ U := by
  obtain ⟨S, t, ht, hsub⟩ := isOpen_pi_iff.1 hU f hf
  exact ⟨S, fun x hx ↦ hsub fun s hs ↦ by rw [hx s hs]; exact (ht s hs).2⟩

/-! ### The group, the subgroup and the quotient -/

/-- The coordinates of the cube `G`: two copies of `ℝ` and one extra point. -/
abbrev J := (ℝ ⊕ ℝ) ⊕ Unit

/-- The compact group `G = C2 ^ J`. -/
abbrev G := J → C2

/-- The quotient cube `Q = C2 ^ (ℝ ⊕ ℝ)`. -/
abbrev Q := ℝ ⊕ ℝ → C2

/-- The restriction map `q : G → Q`. -/
def q (g : G) : Q := fun x ↦ g (Sum.inl x)

/-- The subgroup of `G` of functions trivial on `ℝ ⊕ ℝ`, of order two. -/
def H : Subgroup G where
  carrier := {g | ∀ x, g (Sum.inl x) = 1}
  mul_mem' {a b} ha hb x := by simp [ha x, hb x]
  one_mem' _ := rfl
  inv_mem' {a} ha x := by simp [ha x]

/-- The subgroup `H` is compact. -/
theorem isCompact_H : IsCompact (H : Set G) := by
  refine IsClosed.isCompact ?_
  change IsClosed {g : G | ∀ x, g (Sum.inl x) = 1}
  simp only [ofPred_forall]
  exact isClosed_iInter fun x ↦ isClosed_eq (continuous_apply _) continuous_const

/-- The restriction map is a quotient map: it has a continuous section. -/
theorem isQuotientMap_q : IsQuotientMap q := by
  refine IsQuotientMap.of_inverse (f := fun y : Q ↦ (Sum.elim y 1 : G)) ?_ ?_ fun _ ↦ rfl
  · refine continuous_pi fun j ↦ ?_
    rcases j with x | t
    · exact continuous_apply x
    · exact continuous_const
  · exact continuous_pi fun x ↦ continuous_apply _

/-- The fibres of `q` are the cosets of `H`. -/
theorem q_eq_iff (g₁ g₂ : G) : q g₁ = q g₂ ↔ g₁⁻¹ * g₂ ∈ H := by
  change _ ↔ ∀ x, (g₁⁻¹ * g₂) (Sum.inl x) = 1
  simp only [Pi.mul_apply, Pi.inv_apply, inv_mul_eq_one, funext_iff, q]

/-! ### The Dugundji compactum `F` -/

/-- The subset `F` of `G`: points with value `1` at the extra coordinate that are trivial on the
right copy of `ℝ`, and points with value `u` there that are trivial on the left copy. -/
def F : Set G :=
  {g | g (Sum.inr ()) = 1 ∧ ∀ i, g (Sum.inl (Sum.inr i)) = 1} ∪
    {g | g (Sum.inr ()) = u ∧ ∀ i, g (Sum.inl (Sum.inl i)) = 1}

/-- Trivialise the right copy of `ℝ`. -/
def killRight (g : G) : G :=
  Sum.elim (Sum.elim (fun i ↦ g (Sum.inl (Sum.inl i))) 1) fun t ↦ g (Sum.inr t)

/-- Trivialise the left copy of `ℝ`. -/
def killLeft (g : G) : G :=
  Sum.elim (Sum.elim 1 fun i ↦ g (Sum.inl (Sum.inr i))) fun t ↦ g (Sum.inr t)

/-- The retraction of `G` onto `F`. -/
def retr (g : G) : G :=
  if g (Sum.inr ()) = 1 then killRight g else killLeft g

/-- Trivialising the right copy is continuous. -/
theorem continuous_killRight : Continuous killRight := by
  refine continuous_pi fun j ↦ ?_
  rcases j with (i | i) | t
  · exact continuous_apply _
  · exact continuous_const
  · exact continuous_apply _

/-- Trivialising the left copy is continuous. -/
theorem continuous_killLeft : Continuous killLeft := by
  refine continuous_pi fun j ↦ ?_
  rcases j with (i | i) | t
  · exact continuous_const
  · exact continuous_apply _
  · exact continuous_apply _

/-- The retraction is continuous. -/
theorem continuous_retr : Continuous retr := by
  have hcl : IsClopen {g : G | g (Sum.inr ()) = 1} :=
    (isClopen_discrete {(1 : C2)}).preimage (continuous_apply _)
  exact continuous_killRight.if (fun a ha ↦ by simp [hcl.frontier_eq] at ha) continuous_killLeft

/-- The retraction takes values in `F`. -/
theorem retr_mem (g : G) : retr g ∈ F := by
  unfold retr
  split_ifs with h
  · exact Or.inl ⟨h, fun _ ↦ rfl⟩
  · exact Or.inr ⟨(c2_cases _).resolve_left h, fun _ ↦ rfl⟩

/-- The retraction fixes `F`. -/
theorem retr_fix (g : G) (hg : g ∈ F) : retr g = g := by
  rcases hg with ⟨h1, h2⟩ | ⟨h1, h2⟩
  · rw [retr, ite_eq_left h1]
    funext j
    rcases j with (i | i) | t
    · rfl
    · exact (h2 i).symm
    · rfl
  · rw [retr, ite_eq_right (h1 ▸ u_ne_one)]
    funext j
    rcases j with (i | i) | t
    · exact (h2 i).symm
    · rfl
    · rfl

/-- The set `F` is closed in `G`. -/
theorem isClosed_F : IsClosed F := by
  have : F = {g | retr g = g} :=
    Set.ext fun g ↦ ⟨retr_fix g, fun h ↦ by have := retr_mem g; rwa [h] at this⟩
  rw [this]
  exact isClosed_eq continuous_retr continuous_id

/-- The set `F` is a Dugundji compactum, as a retract of the cube `G`. -/
theorem isDugundjiCompact_F : IsDugundjiCompact F := by
  refine ⟨isCompact_iff_compactSpace.1 isClosed_F.isCompact, inferInstance, ?_⟩
  intro Z _ _ _ hZ C hC f hf
  obtain ⟨g, hg, hgf⟩ := cube_extend hZ hC (fun c ↦ (f c : G)) (continuous_subtypeVal.comp hf)
  refine ⟨fun z ↦ ⟨retr (g z), retr_mem _⟩, (continuous_retr.comp hg).subtype_mk _,
    fun c ↦ Subtype.ext ?_⟩
  change retr (g c) = f c
  rw [hgf c]
  exact retr_fix _ (f c).property

/-! ### The image `q '' F` is not Dugundji -/

/-- The cube `Q` has covering dimension `0`. -/
theorem coveringDimLe_zero_Q : CoveringDimLe 0 Q := by
  intro k U hUo hUcov
  obtain ⟨V, hVo, hVU, hVcov, hord⟩ :=
    TopologyByExample.PolishSpaces.zeroDimensional_lindelof_coveringDimLe_zero (X := Q)
      k U hUo hUcov
  exact ⟨k, V, fun j ↦ ⟨hVo j, j, hVU j⟩, hVcov, hord⟩

/-- The image `q '' F` is not a Dugundji compactum. -/
theorem not_isDugundjiCompact_image : ¬ IsDugundjiCompact (q '' F) := by
  classical
  rintro ⟨hcpt, -, hext⟩
  have hWc : IsClosed (q '' F) := (isCompact_iff_compactSpace.2 hcpt).isClosed
  obtain ⟨r, hr, hrid⟩ :=
    hext Q inferInstance inferInstance coveringDimLe_zero_Q _ hWc id continuous_id
  have hrc : Continuous fun x ↦ (r x : Q) := continuous_subtypeVal.comp hr
  have hfix : ∀ y ∈ q '' F, (r y : Q) = y := fun y hy ↦ congrArg Subtype.val (hrid ⟨y, hy⟩)
  -- Every point of `q '' F` is trivial on one of the two copies of `ℝ`.
  have hrW : ∀ x, (∀ i, (r x : Q) (Sum.inl i) = 1) ∨ (∀ j, (r x : Q) (Sum.inr j) = 1) := by
    intro x
    obtain ⟨g, hg, hgx⟩ := (r x).property
    rcases hg with ⟨-, h⟩ | ⟨-, h⟩
    · exact Or.inr fun j ↦ by rw [← hgx]; exact h j
    · exact Or.inl fun i ↦ by rw [← hgx]; exact h i
  have ha : ∀ i : ℝ, Pi.mulSingle (Sum.inl i) u ∈ q '' F := fun i ↦
    ⟨Sum.elim (Pi.mulSingle (Sum.inl i) u) 1,
      Or.inl ⟨rfl, fun _ ↦ Pi.mulSingle_eq_of_ne (by simp) _⟩, rfl⟩
  have hb : ∀ j : ℝ, Pi.mulSingle (Sum.inr j) u ∈ q '' F := fun j ↦
    ⟨Sum.elim (Pi.mulSingle (Sum.inr j) u) fun _ ↦ u,
      Or.inr ⟨rfl, fun _ ↦ Pi.mulSingle_eq_of_ne (by simp) _⟩, rfl⟩
  -- Continuity of `r` at the points `aᵢ` and `bⱼ`.
  have hS : ∀ i : ℝ, ∃ S : Finset (ℝ ⊕ ℝ), ∀ x : Q,
      (∀ s ∈ S, x s = (Pi.mulSingle (Sum.inl i) u : Q) s) → (r x : Q) (Sum.inl i) = u := by
    intro i
    obtain ⟨S, hS⟩ := exists_finset_of_isOpen ((isOpen_discrete {u}).preimage
      ((continuous_apply (Sum.inl i)).comp hrc)) (by
        change (r _ : Q) (Sum.inl i) = u
        rw [hfix _ (ha i)]
        simp)
    exact ⟨S, hS⟩
  have hT : ∀ j : ℝ, ∃ T : Finset (ℝ ⊕ ℝ), ∀ x : Q,
      (∀ s ∈ T, x s = (Pi.mulSingle (Sum.inr j) u : Q) s) → (r x : Q) (Sum.inr j) = u := by
    intro j
    obtain ⟨S, hS⟩ := exists_finset_of_isOpen ((isOpen_discrete {u}).preimage
      ((continuous_apply (Sum.inr j)).comp hrc)) (by
        change (r _ : Q) (Sum.inr j) = u
        rw [hfix _ (hb j)]
        simp)
    exact ⟨S, hS⟩
  choose S hS using hS
  choose T hT using hT
  -- The point `aᵢ bⱼ` is sent outside `q '' F` when `j ∉ Sᵢ` and `i ∉ Tⱼ`.
  have hc : ∀ i j : ℝ, Sum.inr j ∉ S i → Sum.inl i ∉ T j → False := by
    intro i j hj hi
    have h1 := hS i (Pi.mulSingle (Sum.inl i) u * Pi.mulSingle (Sum.inr j) u) fun s hs ↦ by
      have hne : s ≠ Sum.inr j := fun h ↦ hj (h ▸ hs)
      rw [Pi.mul_apply, Pi.mulSingle_eq_of_ne hne, mul_one]
    have h2 := hT j (Pi.mulSingle (Sum.inl i) u * Pi.mulSingle (Sum.inr j) u) fun s hs ↦ by
      have hne : s ≠ Sum.inl i := fun h ↦ hi (h ▸ hs)
      rw [Pi.mul_apply, Pi.mulSingle_eq_of_ne hne, one_mul]
    rcases hrW (Pi.mulSingle (Sum.inl i) u * Pi.mulSingle (Sum.inr j) u) with h | h
    · exact u_ne_one (h1.symm.trans (h i))
    · exact u_ne_one (h2.symm.trans (h j))
  have hcount : {j : ℝ | ∃ n : ℕ, Sum.inr j ∈ S n}.Countable := by
    have : {j : ℝ | ∃ n : ℕ, Sum.inr j ∈ S n} =
        ⋃ n : ℕ, Sum.inr ⁻¹' (S n : Set (ℝ ⊕ ℝ)) := by
      ext
      simp
    rw [this]
    exact countable_iUnion fun n ↦
      ((S n).finite_toSet.preimage Sum.inr_injective.injOn).countable
  obtain ⟨j, hj⟩ : ∃ j : ℝ, ∀ n : ℕ, Sum.inr j ∉ S n := by
    by_contra! h
    exact Cardinal.not_countable_real (hcount.mono fun j _ ↦ h j)
  obtain ⟨n, hn⟩ := ((T j).finite_toSet.preimage
    (f := fun n : ℕ ↦ (Sum.inl (n : ℝ) : ℝ ⊕ ℝ))
    (Sum.inl_injective.comp Nat.cast_injective).injOn).exists_notMem
  exact hc n j (hj n) hn

/-- The answer to Arhangel'skii's question is negative: the image of a Dugundji compactum under
the quotient map `G → G/H` by a compact (here finite) subgroup need not be Dugundji. -/
theorem disproved : ¬ QagtPartQ2.ArhangelskiiQuotientImageDugundjiCompact := fun h ↦
  not_isDugundjiCompact_image (h G H Q q inferInstance inferInstance isCompact_H isQuotientMap_q
    q_eq_iff F isDugundjiCompact_F)

end TopologyByExample.OpenProblems.Solutions.TbeOp2421
