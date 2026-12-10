/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch57To70

/-!
# The spectrum of the lattice of ICO sets

For a topological space `X`, the ICO sets of `X` (open sets meeting every compact open set in a
compact set) form a bounded lattice of sets under `∩` and `∪`. We build its spectrum `Sp X`: the
lattice homomorphisms to `Bool`, encoded as functions `Set X → Bool` that vanish off the ICO
sets, topologised by the basic sets `D U = {h | h U = true}`. We prove that `Sp X` is a spectral
space, that `e : X → Sp X`, `e x U = [x ∈ U]`, is a spectral map, and that every spectral map
from `X` to a spectral space factors uniquely through `e` by a spectral map. No hypothesis on
`X` is needed.

Compactness of `Sp X` comes from the compactness of the closed subspace of lattice
homomorphisms in the product `Bool ^ Set X`, whose topology is finer than that of `Sp X`. The
compact open sets of `Sp X` are exactly the sets `D U`. Given a spectral map `f : X → Z` to a
spectral space, the image of `h` is the generic point of the closed irreducible set obtained by
removing from `Z` every compact open `W` with `h (f ⁻¹' W) = false`.

The construction and argument were proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra)
asked for help on this problem, and checked by the agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set TopologicalSpace TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Opit2Ch57To70

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4110

/-! ### ICO sets form a bounded lattice -/

section Ico

variable {X : Type} [TopologicalSpace X]

/-- The whole space is an ICO set. -/
theorem isIcoSet_univ : IsIcoSet (univ : Set X) :=
  ⟨isOpen_univ, fun Q hQ _ ↦ by simpa using hQ⟩

/-- The empty set is an ICO set. -/
theorem isIcoSet_empty : IsIcoSet (∅ : Set X) :=
  ⟨isOpen_empty, fun _ _ _ ↦ by simp⟩

/-- The intersection of two ICO sets is an ICO set. -/
theorem isIcoSet_inter {U V : Set X} (hU : IsIcoSet U) (hV : IsIcoSet V) : IsIcoSet (U ∩ V) :=
  ⟨hU.1.inter hV.1, fun Q hQ hQo ↦ by
    rw [inter_assoc]; exact hU.2 _ (hV.2 Q hQ hQo) (hV.1.inter hQo)⟩

/-- The union of two ICO sets is an ICO set. -/
theorem isIcoSet_union {U V : Set X} (hU : IsIcoSet U) (hV : IsIcoSet V) : IsIcoSet (U ∪ V) :=
  ⟨hU.1.union hV.1, fun Q hQ hQo ↦ by
    rw [union_inter_distrib_right]; exact (hU.2 Q hQ hQo).union (hV.2 Q hQ hQo)⟩

/-- A property of sets containing `∅` and closed under binary unions holds for every finite
union of sets having it. -/
theorem finset_union {α ι : Type*} (P : Set α → Prop) (h0 : P ∅)
    (hu : ∀ A B, P A → P B → P (A ∪ B)) (s : ι → Set α) (hs : ∀ i, P (s i))
    (t : Finset ι) : P (⋃ i ∈ t, s i) := by
  classical
  refine Finset.induction_on t (by simpa using h0) ?_
  intro i t _ ih
  rw [Finset.set_biUnion_insert]
  exact hu _ _ (hs i) ih

end Ico

/-! ### Spectral spaces -/

section Spectral

variable {Z : Type} [TopologicalSpace Z]

/-- In a spectral space the ICO sets are exactly the compact open sets. -/
theorem isIcoSet_iff_of_spectral (hZ : IsSpectralSpace Z) {W : Set Z} :
    IsIcoSet W ↔ IsCompact W ∧ IsOpen W := by
  obtain ⟨-, hcpt, -, hint⟩ := hZ
  exact ⟨fun h ↦ ⟨by simpa using h.2 univ isCompact_univ isOpen_univ, h.1⟩,
    fun h ↦ ⟨h.2, fun Q hQ hQo ↦ hint _ _ h.1 h.2 hQ hQo⟩⟩

/-- In a spectral space, two points lying in the same compact open sets are equal. -/
theorem eq_of_forall_compactOpen (hZ : IsSpectralSpace Z) {a b : Z}
    (h : ∀ W : Set Z, IsCompact W → IsOpen W → (a ∈ W ↔ b ∈ W)) : a = b := by
  obtain ⟨hsob, -, ⟨B, hB, hBc⟩, -⟩ := hZ
  have hab : closure ({a} : Set Z) = closure {b} :=
    inseparable_iff_closure_eq.1
      (hB.inseparable_iff.2 fun s hs ↦ h s (hBc s hs).1 (hBc s hs).2)
  obtain ⟨z, -, hz⟩ := hsob (closure {b}) isClosed_closure isIrreducible_singleton.closure
  exact (hz a hab).trans (hz b rfl).symm

end Spectral

/-! ### The spectrum -/

variable {X : Type} [TopologicalSpace X]

/-- A function `Set X → Bool` is a *point* if it vanishes off the ICO sets and restricts to a
bounded lattice homomorphism on the ICO sets. -/
structure IsPt (h : Set X → Bool) : Prop where
  /-- Only ICO sets take the value `true`. -/
  supp : ∀ U, h U = true → IsIcoSet U
  /-- The empty set goes to `false`. -/
  empty : h ∅ = false
  /-- The whole space goes to `true`. -/
  univ : h univ = true
  /-- Meets are preserved. -/
  inter : ∀ U V, IsIcoSet U → IsIcoSet V → h (U ∩ V) = (h U && h V)
  /-- Joins are preserved. -/
  union : ∀ U V, IsIcoSet U → IsIcoSet V → h (U ∪ V) = (h U || h V)

/-- The spectrum of the lattice of ICO sets of `X`. -/
@[ext]
structure Sp (X : Type) [TopologicalSpace X] : Type where
  /-- The underlying function. -/
  val : Set X → Bool
  /-- It is a point. -/
  prop : IsPt val

/-- The basic open set of points sending `U` to `true`. -/
def D (U : Set X) : Set (Sp X) := {y | y.val U = true}

/-- The spectral topology, generated by the basic sets `D U`. -/
instance : TopologicalSpace (Sp X) := generateFrom (range D)

/-- Membership in a basic set. -/
theorem mem_D {U : Set X} {y : Sp X} : y ∈ D U ↔ y.val U = true := Iff.rfl

/-- `D` sends `∅` to `∅`. -/
theorem D_empty : D (∅ : Set X) = ∅ := by
  ext y; simp [mem_D, y.prop.empty]

/-- `D` sends the whole space to the whole space. -/
theorem D_univ : D (univ : Set X) = univ := by
  ext y; simp [mem_D, y.prop.univ]

/-- `D` vanishes off the ICO sets. -/
theorem D_of_not {U : Set X} (hU : ¬ IsIcoSet U) : D U = ∅ := by
  ext y; simp only [mem_D, mem_empty_iff_false, iff_false]
  exact fun h ↦ hU (y.prop.supp U h)

/-- `D` preserves meets of ICO sets. -/
theorem D_inter {U V : Set X} (hU : IsIcoSet U) (hV : IsIcoSet V) :
    D U ∩ D V = D (U ∩ V) := by
  ext y; simp [mem_D, y.prop.inter U V hU hV]

/-- `D` preserves joins of ICO sets. -/
theorem D_union {U V : Set X} (hU : IsIcoSet U) (hV : IsIcoSet V) :
    D U ∪ D V = D (U ∪ V) := by
  ext y; simp [mem_D, y.prop.union U V hU hV]

/-- The basic sets form a basis of the spectral topology. -/
theorem isTopologicalBasis_D : IsTopologicalBasis (range (D (X := X))) where
  exists_subset_inter := by
    rintro _ ⟨U, rfl⟩ _ ⟨V, rfl⟩ y ⟨hU, hV⟩
    have h := D_inter (y.prop.supp U hU) (y.prop.supp V hV)
    exact ⟨D (U ∩ V), ⟨_, rfl⟩, by rw [← h]; exact ⟨hU, hV⟩, h.symm.subset⟩
  sUnion_eq := sUnion_eq_univ_iff.2 fun y ↦ ⟨D univ, ⟨_, rfl⟩, y.prop.univ⟩
  eq_generateFrom := rfl

/-- Basic sets are open. -/
theorem isOpen_D (U : Set X) : IsOpen (D U) := isTopologicalBasis_D.isOpen ⟨U, rfl⟩

instance : T0Space (Sp X) := by
  rw [t0Space_iff_inseparable]
  intro x y h
  rw [isTopologicalBasis_D.inseparable_iff] at h
  ext U
  exact Bool.eq_iff_iff.2 (h _ ⟨U, rfl⟩)

/-- The points form a closed subset of the product `Bool ^ Set X`. -/
theorem isClosed_setOf_isPt : IsClosed {h : Set X → Bool | IsPt h} := by
  have e : {h : Set X → Bool | IsPt h} =
      (⋂ U, ⋂ (_ : ¬ IsIcoSet U), {h : Set X → Bool | h U = false}) ∩
        {h | h ∅ = false} ∩ {h | h univ = true} ∩
        (⋂ U, ⋂ V, ⋂ (_ : IsIcoSet U ∧ IsIcoSet V), {h | h (U ∩ V) = (h U && h V)}) ∩
        (⋂ U, ⋂ V, ⋂ (_ : IsIcoSet U ∧ IsIcoSet V), {h | h (U ∪ V) = (h U || h V)}) := by
    ext h
    simp only [mem_ofPred_eq, mem_inter_iff, mem_iInter]
    constructor
    · intro hp
      refine ⟨⟨⟨⟨fun U hU ↦ ?_, hp.empty⟩, hp.univ⟩, fun U V hUV ↦ hp.inter U V hUV.1 hUV.2⟩,
        fun U V hUV ↦ hp.union U V hUV.1 hUV.2⟩
      cases hhU : h U
      · rfl
      · exact absurd (hp.supp U hhU) hU
    · rintro ⟨⟨⟨⟨h1, h2⟩, h3⟩, h4⟩, h5⟩
      refine ⟨fun U hU ↦ ?_, h2, h3, fun U V hU hV ↦ h4 U V ⟨hU, hV⟩,
        fun U V hU hV ↦ h5 U V ⟨hU, hV⟩⟩
      by_contra hn
      rw [h1 U hn] at hU
      exact Bool.false_ne_true hU
  rw [e]
  have hc : ∀ U : Set X, Continuous fun h : Set X → Bool ↦ h U := fun U ↦ continuous_apply U
  refine ((((isClosed_iInter fun U ↦ isClosed_iInter fun _ ↦
    isClosed_eq (hc U) continuous_const).inter (isClosed_eq (hc _) continuous_const)).inter
    (isClosed_eq (hc _) continuous_const)).inter ?_).inter ?_
  · exact isClosed_iInter fun U ↦ isClosed_iInter fun V ↦ isClosed_iInter fun _ ↦
      isClosed_eq (hc _) ((continuous_of_discreteTopology
        (f := fun p : Bool × Bool ↦ p.1 && p.2)).comp ((hc U).prodMk (hc V)))
  · exact isClosed_iInter fun U ↦ isClosed_iInter fun V ↦ isClosed_iInter fun _ ↦
      isClosed_eq (hc _) ((continuous_of_discreteTopology
        (f := fun p : Bool × Bool ↦ p.1 || p.2)).comp ((hc U).prodMk (hc V)))

/-- The identity from the product-topology subspace of points to the spectrum. -/
def toSp (h : {h : Set X → Bool | IsPt h}) : Sp X := ⟨h.val, h.property⟩

/-- The identity from the product topology to the spectral topology is continuous. -/
theorem continuous_toSp : Continuous (toSp (X := X)) := by
  refine isTopologicalBasis_D.continuous_iff.2 ?_
  rintro _ ⟨U, rfl⟩
  have := (isOpen_discrete ({true} : Set Bool)).preimage
    ((continuous_apply U).comp (continuous_subtypeVal (p := fun h : Set X → Bool ↦ IsPt h)))
  exact this

/-- Basic sets are compact. -/
theorem isCompact_D (U : Set X) : IsCompact (D U) := by
  have : CompactSpace {h : Set X → Bool | IsPt h} :=
    isCompact_iff_compactSpace.1 isClosed_setOf_isPt.isCompact
  have hc : IsClosed ((fun h : {h : Set X → Bool | IsPt h} ↦ h.val U) ⁻¹' {true}) :=
    (isClosed_discrete _).preimage ((continuous_apply U).comp continuous_subtypeVal)
  convert hc.isCompact.image continuous_toSp using 1
  ext y
  exact ⟨fun hy ↦ ⟨⟨y.val, y.prop⟩, hy, rfl⟩, by rintro ⟨h, hh, rfl⟩; exact hh⟩

instance : CompactSpace (Sp X) := ⟨by simpa [D_univ] using isCompact_D (univ : Set X)⟩

/-- Every compact open set of the spectrum is a basic set `D U` with `U` an ICO set. -/
theorem exists_eq_D {O : Set (Sp X)} (hc : IsCompact O) (ho : IsOpen O) :
    ∃ U, IsIcoSet U ∧ O = D U := by
  obtain ⟨t, ht⟩ := hc.elim_finite_subcover
    (fun i : {U : Set X // IsIcoSet U ∧ D U ⊆ O} ↦ D i.val) (fun i ↦ isOpen_D _) (by
      intro y hy
      obtain ⟨_, ⟨U, rfl⟩, hyU, hUO⟩ := isTopologicalBasis_D.exists_subset_of_mem_open hy ho
      exact mem_iUnion.2 ⟨⟨U, y.prop.supp U hyU, hUO⟩, hyU⟩)
  obtain ⟨U, hU, hUe⟩ := finset_union (fun A ↦ ∃ U, IsIcoSet U ∧ A = D U)
    ⟨∅, isIcoSet_empty, D_empty.symm⟩
    (by
      rintro _ _ ⟨U, hU, rfl⟩ ⟨V, hV, rfl⟩
      exact ⟨U ∪ V, isIcoSet_union hU hV, D_union hU hV⟩)
    (fun i : {U : Set X // IsIcoSet U ∧ D U ⊆ O} ↦ D i.val)
    (fun i ↦ ⟨i.val, i.property.1, rfl⟩) t
  refine ⟨U, hU, Subset.antisymm (ht.trans hUe.subset) ?_⟩
  rw [← hUe]
  exact iUnion₂_subset fun i _ ↦ i.property.2

/-- The spectrum is a sober space. -/
theorem isSoberSpace_Sp : IsSoberSpace (Sp X) := by
  classical
  intro C hC hirr
  let g : Set X → Bool := fun U ↦ decide (C ∩ D U).Nonempty
  have hpt : IsPt g :=
    { supp := fun U hU ↦ by
        obtain ⟨y, -, hy⟩ := of_decide_eq_true hU
        exact y.prop.supp U hy
      empty := by simp [g, D_empty]
      univ := by simpa [g, D_univ] using hirr.nonempty
      inter := fun U V hU hV ↦ by
        change decide (C ∩ D (U ∩ V)).Nonempty = (decide _ && decide _)
        rw [← D_inter hU hV, Bool.eq_iff_iff]
        simp only [Bool.and_eq_true, decide_eq_true_eq]
        exact ⟨fun ⟨y, hy, h1, h2⟩ ↦ ⟨⟨y, hy, h1⟩, ⟨y, hy, h2⟩⟩,
          fun ⟨h1, h2⟩ ↦ hirr.2 _ _ (isOpen_D U) (isOpen_D V) h1 h2⟩
      union := fun U V hU hV ↦ by
        change decide (C ∩ D (U ∪ V)).Nonempty = (decide _ || decide _)
        rw [← D_union hU hV, Bool.eq_iff_iff]
        simp only [Bool.or_eq_true, decide_eq_true_eq, inter_union_distrib_left,
          union_nonempty] }
  let y0 : Sp X := ⟨g, hpt⟩
  have hmem : ∀ U, y0 ∈ D U ↔ (C ∩ D U).Nonempty := fun U ↦ decide_eq_true_iff
  have hy0 : y0 ∈ C := by
    by_contra hn
    obtain ⟨_, ⟨U, rfl⟩, hyU, hsub⟩ :=
      isTopologicalBasis_D.exists_subset_of_mem_open (show y0 ∈ Cᶜ from hn) hC.isOpen_compl
    obtain ⟨c, hc, hcU⟩ := (hmem U).1 hyU
    exact hsub hcU hc
  have hcl : closure {y0} = C := by
    refine Subset.antisymm (closure_minimal (singleton_subset_iff.2 hy0) hC) fun c hc ↦ ?_
    refine isTopologicalBasis_D.mem_closure_iff.2 ?_
    rintro _ ⟨U, rfl⟩ hcU
    exact ⟨y0, (hmem U).2 ⟨c, hc, hcU⟩, rfl⟩
  exact ⟨y0, hcl, fun y hy ↦ (inseparable_iff_closure_eq.2 (hy.trans hcl.symm)).eq⟩

/-- The spectrum is a spectral space. -/
theorem isSpectralSpace_Sp : IsSpectralSpace (Sp X) := by
  refine ⟨isSoberSpace_Sp, inferInstance, ⟨range D, isTopologicalBasis_D, ?_⟩, ?_⟩
  · rintro _ ⟨U, rfl⟩
    exact ⟨isCompact_D U, isOpen_D U⟩
  · intro O O' hc ho hc' ho'
    obtain ⟨U, hU, rfl⟩ := exists_eq_D hc ho
    obtain ⟨V, hV, rfl⟩ := exists_eq_D hc' ho'
    rw [D_inter hU hV]
    exact isCompact_D _

/-! ### The map `e` -/

open scoped Classical in
/-- The canonical map `X → Sp X`: `e x` sends an ICO set to `true` iff it contains `x`. -/
noncomputable def e (x : X) : Sp X where
  val U := decide (x ∈ U ∧ IsIcoSet U)
  prop :=
    { supp := fun _ h ↦ (of_decide_eq_true h).2
      empty := by simp
      univ := by simp only [decide_eq_true_eq]; exact ⟨mem_univ x, isIcoSet_univ⟩
      inter := fun U V hU hV ↦ by
        rw [Bool.eq_iff_iff]
        simp only [Bool.and_eq_true, decide_eq_true_eq, mem_inter_iff]
        exact ⟨fun ⟨⟨a, b⟩, _⟩ ↦ ⟨⟨a, hU⟩, ⟨b, hV⟩⟩,
          fun ⟨⟨a, _⟩, ⟨b, _⟩⟩ ↦ ⟨⟨a, b⟩, isIcoSet_inter hU hV⟩⟩
      union := fun U V hU hV ↦ by
        rw [Bool.eq_iff_iff]
        simp only [Bool.or_eq_true, decide_eq_true_eq, mem_union]
        exact ⟨fun ⟨h, _⟩ ↦ h.imp (fun a ↦ ⟨a, hU⟩) (fun a ↦ ⟨a, hV⟩),
          fun h ↦ ⟨h.imp And.left And.left, isIcoSet_union hU hV⟩⟩ }

/-- The value of `e x` at a set. -/
theorem e_val (x : X) (U : Set X) : (e x).val U = true ↔ x ∈ U ∧ IsIcoSet U := by
  simp [e]

/-- The preimage of `D U` under `e` is `U`, for an ICO set `U`. -/
theorem preimage_e_D {U : Set X} (hU : IsIcoSet U) : e ⁻¹' D U = U := by
  ext x
  exact (e_val x U).trans (and_iff_left hU)

/-- The canonical map is spectral. -/
theorem isSpectralMap_e : IsSpectralMap (e (X := X)) := by
  refine ⟨isTopologicalBasis_D.continuous_iff.2 ?_, fun W hW ↦ ?_⟩
  · rintro _ ⟨U, rfl⟩
    by_cases hU : IsIcoSet U
    · rw [preimage_e_D hU]; exact hU.1
    · rw [D_of_not hU, preimage_empty]; exact isOpen_empty
  · obtain ⟨hc, ho⟩ := (isIcoSet_iff_of_spectral isSpectralSpace_Sp).1 hW
    obtain ⟨U, hU, rfl⟩ := exists_eq_D hc ho
    rw [preimage_e_D hU]
    exact hU

/-! ### The universal property -/

section Lift

variable {Z : Type} [TopologicalSpace Z]

/-- A point of the spectrum is monotone on ICO sets. -/
theorem val_mono (y : Sp X) {A B : Set X} (hA : IsIcoSet A) (hB : IsIcoSet B) (hAB : A ⊆ B)
    (h : y.val A = true) : y.val B = true := by
  have := y.prop.union A B hA hB
  rw [union_eq_right.2 hAB] at this
  rw [this, h, Bool.true_or]

/-- Preimages of compact open sets under a spectral map to a spectral space are ICO sets. -/
theorem preimage_isIcoSet (hZ : IsSpectralSpace Z) {f : X → Z} (hf : IsSpectralMap f)
    {W : Set Z} (hW : IsCompact W) (hWo : IsOpen W) : IsIcoSet (f ⁻¹' W) :=
  hf.2 W ((isIcoSet_iff_of_spectral hZ).2 ⟨hW, hWo⟩)

/-- The closed set attached to a point `y` of the spectrum and a map `f : X → Z`: the
complement of the union of the compact open sets `W` with `y (f ⁻¹' W) = false`. -/
def F (f : X → Z) (y : Sp X) : Set Z :=
  (⋃₀ {W | IsCompact W ∧ IsOpen W ∧ y.val (f ⁻¹' W) = false})ᶜ

/-- The set `F f y` is closed. -/
theorem isClosed_F (f : X → Z) (y : Sp X) : IsClosed (F f y) :=
  (isOpen_sUnion (s := {W | IsCompact W ∧ IsOpen W ∧ y.val (f ⁻¹' W) = false})
    fun _ hW ↦ hW.2.1).isClosed_compl

/-- A compact open set containing a point of `F f y` is sent to `true`. -/
theorem val_of_mem_F {f : X → Z} {y : Sp X} {W : Set Z} (hW : IsCompact W) (hWo : IsOpen W)
    {a : Z} (haF : a ∈ F f y) (haW : a ∈ W) : y.val (f ⁻¹' W) = true := by
  by_contra hn
  exact haF ⟨W, ⟨hW, hWo, Bool.not_eq_true _ ▸ hn⟩, haW⟩

/-- A compact open set sent to `true` meets `F f y`. -/
theorem nonempty_F_inter (hZ : IsSpectralSpace Z) {f : X → Z} (hf : IsSpectralMap f)
    (y : Sp X) {W : Set Z} (hW : IsCompact W) (hWo : IsOpen W)
    (hy : y.val (f ⁻¹' W) = true) : (F f y ∩ W).Nonempty := by
  by_contra hne
  have hsub : W ⊆ ⋃ i : {V : Set Z // IsCompact V ∧ IsOpen V ∧ y.val (f ⁻¹' V) = false},
      i.val := by
    intro z hz
    by_contra hz'
    refine hne ⟨z, ?_, hz⟩
    rintro ⟨V, hV, hzV⟩
    exact hz' (mem_iUnion.2 ⟨⟨V, hV⟩, hzV⟩)
  obtain ⟨t, ht⟩ := hW.elim_finite_subcover _ (fun i ↦ i.property.2.1) hsub
  obtain ⟨hVc, hVo, hVf⟩ := finset_union
    (fun V ↦ IsCompact V ∧ IsOpen V ∧ y.val (f ⁻¹' V) = false)
    ⟨isCompact_empty, isOpen_empty, by rw [preimage_empty]; exact y.prop.empty⟩
    (fun A B ⟨hA, hAo, hAf⟩ ⟨hB, hBo, hBf⟩ ↦ ⟨hA.union hB, hAo.union hBo, by
      rw [preimage_union, y.prop.union _ _ (preimage_isIcoSet hZ hf hA hAo)
        (preimage_isIcoSet hZ hf hB hBo), hAf, hBf]; rfl⟩)
    (fun i ↦ i.val) (fun i ↦ i.property) t
  have := val_mono y (preimage_isIcoSet hZ hf hW hWo) (preimage_isIcoSet hZ hf hVc hVo)
    (preimage_mono ht) hy
  rw [hVf] at this
  exact Bool.false_ne_true this

/-- The set `F f y` is irreducible. -/
theorem isIrreducible_F (hZ : IsSpectralSpace Z) {f : X → Z} (hf : IsSpectralMap f)
    (y : Sp X) : IsIrreducible (F f y) := by
  have : CompactSpace Z := hZ.2.1
  obtain ⟨B, hB, hBc⟩ := hZ.2.2.1
  refine ⟨?_, ?_⟩
  · obtain ⟨z, hz, -⟩ := nonempty_F_inter hZ hf y isCompact_univ isOpen_univ
      (by rw [preimage_univ]; exact y.prop.univ)
    exact ⟨z, hz⟩
  · rintro u v hu hv ⟨a, haF, hau⟩ ⟨b, hbF, hbv⟩
    obtain ⟨W1, hW1B, haW1, hW1u⟩ := hB.exists_subset_of_mem_open hau hu
    obtain ⟨W2, hW2B, hbW2, hW2v⟩ := hB.exists_subset_of_mem_open hbv hv
    have h1 := val_of_mem_F (hBc _ hW1B).1 (hBc _ hW1B).2 haF haW1
    have h2 := val_of_mem_F (hBc _ hW2B).1 (hBc _ hW2B).2 hbF hbW2
    have hc := hZ.2.2.2 _ _ (hBc _ hW1B).1 (hBc _ hW1B).2 (hBc _ hW2B).1 (hBc _ hW2B).2
    have h12 : y.val (f ⁻¹' (W1 ∩ W2)) = true := by
      rw [preimage_inter, y.prop.inter _ _ (preimage_isIcoSet hZ hf (hBc _ hW1B).1
        (hBc _ hW1B).2) (preimage_isIcoSet hZ hf (hBc _ hW2B).1 (hBc _ hW2B).2), h1, h2]
      rfl
    obtain ⟨z, hzF, hz1, hz2⟩ :=
      nonempty_F_inter hZ hf y hc ((hBc _ hW1B).2.inter (hBc _ hW2B).2) h12
    exact ⟨z, hzF, hW1u hz1, hW2v hz2⟩

/-- The factorisation of a spectral map `f : X → Z` through the spectrum: `lift y` is the
generic point of `F f y`. -/
noncomputable def lift (hZ : IsSpectralSpace Z) {f : X → Z} (hf : IsSpectralMap f)
    (y : Sp X) : Z :=
  (hZ.1 (F f y) (isClosed_F f y) (isIrreducible_F hZ hf y)).exists.choose

/-- `lift y` is a generic point of `F f y`. -/
theorem closure_lift (hZ : IsSpectralSpace Z) {f : X → Z} (hf : IsSpectralMap f)
    (y : Sp X) : closure {lift hZ hf y} = F f y :=
  (hZ.1 (F f y) (isClosed_F f y) (isIrreducible_F hZ hf y)).exists.choose_spec

/-- `lift y` lies in a compact open set `W` iff `y` sends `f ⁻¹' W` to `true`. -/
theorem mem_lift_iff (hZ : IsSpectralSpace Z) {f : X → Z} (hf : IsSpectralMap f)
    (y : Sp X) {W : Set Z} (hW : IsCompact W) (hWo : IsOpen W) :
    lift hZ hf y ∈ W ↔ y.val (f ⁻¹' W) = true := by
  refine ⟨fun h ↦ val_of_mem_F hW hWo ?_ h, fun h ↦ ?_⟩
  · rw [← closure_lift hZ hf y]; exact subset_closure rfl
  · obtain ⟨z, hzF, hzW⟩ := nonempty_F_inter hZ hf y hW hWo h
    rw [← closure_lift hZ hf y] at hzF
    obtain ⟨_, hw, rfl⟩ := mem_closure_iff.1 hzF W hWo hzW
    exact hw

/-- Preimages of compact open sets under `lift`. -/
theorem preimage_lift (hZ : IsSpectralSpace Z) {f : X → Z} (hf : IsSpectralMap f)
    {W : Set Z} (hW : IsCompact W) (hWo : IsOpen W) :
    lift hZ hf ⁻¹' W = D (f ⁻¹' W) := by
  ext y
  exact mem_lift_iff hZ hf y hW hWo

/-- Every spectral map from `X` to a spectral space factors uniquely through `e` by a spectral
map. -/
theorem existsUnique_lift (hZ : IsSpectralSpace Z) {f : X → Z} (hf : IsSpectralMap f) :
    ∃! g : Sp X → Z, IsSpectralMap g ∧ ∀ x : X, g (e x) = f x := by
  obtain ⟨B, hB, hBc⟩ := hZ.2.2.1
  refine ⟨lift hZ hf, ⟨⟨hB.continuous_iff.2 fun W hW ↦ ?_, fun W hW ↦ ?_⟩, fun x ↦ ?_⟩, ?_⟩
  · rw [preimage_lift hZ hf (hBc W hW).1 (hBc W hW).2]
    exact isOpen_D _
  · obtain ⟨hc, ho⟩ := (isIcoSet_iff_of_spectral hZ).1 hW
    rw [preimage_lift hZ hf hc ho, isIcoSet_iff_of_spectral isSpectralSpace_Sp]
    exact ⟨isCompact_D _, isOpen_D _⟩
  · refine eq_of_forall_compactOpen hZ fun W hW hWo ↦ ?_
    rw [mem_lift_iff hZ hf _ hW hWo, e_val]
    exact and_iff_left (preimage_isIcoSet hZ hf hW hWo)
  · rintro g' ⟨⟨-, hico⟩, hfac⟩
    funext y
    refine eq_of_forall_compactOpen hZ fun W hW hWo ↦ ?_
    have hI := hico W ((isIcoSet_iff_of_spectral hZ).2 ⟨hW, hWo⟩)
    obtain ⟨hc, ho⟩ := (isIcoSet_iff_of_spectral isSpectralSpace_Sp).1 hI
    obtain ⟨U, hU, hUe⟩ := exists_eq_D hc ho
    have hUf : U = f ⁻¹' W := by
      rw [← preimage_e_D hU, ← hUe]
      ext x
      change g' (e x) ∈ W ↔ f x ∈ W
      rw [hfac]
    subst hUf
    change y ∈ g' ⁻¹' W ↔ _
    rw [hUe, mem_lift_iff hZ hf y hW hWo]
    exact mem_D

end Lift

end TopologyByExample.OpenProblems.Solutions.TbeOp4110
