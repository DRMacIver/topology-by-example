/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# A homogeneous totally separated space that is not completely regular

The space is the Cantor set `ℕ → Bool` with the topology whose basic open sets are the usual open
sets minus countable sets.

* The topology is finer than the usual one, so the space is totally separated.
* Translations `z ↦ z xor a` are homeomorphisms of the usual topology preserving countable sets,
  hence homeomorphisms of the new topology, and they act transitively.
* The countable set `D` of eventually-`false` sequences is closed. If `U ⊇ D` and `V ∋ 1` (the
  constant `true` sequence) were disjoint open sets, `V` would contain a cylinder around `1`
  minus a countable set, `U` a cylinder around a point of `D` in that cylinder minus a countable
  set, and the smaller of the two cylinders minus both countable sets is nonempty by a diagonal
  argument. So the space is not regular.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CountableDeletionCantor

/-- A cylinder in `ℕ → Bool` minus a countable set is nonempty. -/
theorem exists_agree_notMem (d : ℕ → Bool) (N : ℕ) {K : Set (ℕ → Bool)} (hK : K.Countable) :
    ∃ z : ℕ → Bool, (∀ i < N, z i = d i) ∧ z ∉ K := by
  obtain ⟨k, hk⟩ := (hK.insert d).exists_eq_range (insert_nonempty _ _)
  refine ⟨fun i ↦ if i < N then d i else !(k (i - N) i), fun i hi ↦ by simp [hi], fun hz ↦ ?_⟩
  obtain ⟨j, hj⟩ : _ ∈ range k := hk ▸ mem_insert_of_mem _ hz
  have := congrFun hj (N + j)
  simp at this

/-- Every open set of `ℕ → Bool` contains a cylinder around each of its points. -/
theorem exists_cylinder {U : Set (ℕ → Bool)} (hU : IsOpen U) {x : ℕ → Bool} (hx : x ∈ U) :
    ∃ N, ∀ z : ℕ → Bool, (∀ i < N, z i = x i) → z ∈ U := by
  obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.1 hU x hx
  refine ⟨I.sup id + 1, fun z hz ↦ hsub fun a ha ↦ ?_⟩
  rw [hz a (Nat.lt_succ_of_le (Finset.le_sup (f := id) ha))]
  exact (hu a ha).2

/-- The Cantor set, to be given the countable-deletion topology. -/
def Space : Type := ℕ → Bool

/-- The identity map to the Cantor set. -/
def toC (x : Space) : ℕ → Bool := x

/-- The identity map from the Cantor set. -/
def ofC (x : ℕ → Bool) : Space := x

/-- Basic open sets: usual open sets minus countable sets. -/
def basis : Set (Set Space) :=
  {S | ∃ U : Set (ℕ → Bool), IsOpen U ∧ ∃ K : Set Space, K.Countable ∧ S = toC ⁻¹' U \ K}

/-- The countable-deletion topology. -/
instance : TopologicalSpace Space := generateFrom basis

/-- The basic sets form a basis of the topology. -/
theorem isTopologicalBasis : IsTopologicalBasis basis := by
  refine ⟨?_, ?_, rfl⟩
  · rintro _ ⟨U₁, hU₁, K₁, hK₁, rfl⟩ _ ⟨U₂, hU₂, K₂, hK₂, rfl⟩ x hx
    refine ⟨toC ⁻¹' (U₁ ∩ U₂) \ (K₁ ∪ K₂), ⟨_, hU₁.inter hU₂, _, hK₁.union hK₂, rfl⟩, ?_, ?_⟩
    · exact ⟨⟨hx.1.1, hx.2.1⟩, fun h ↦ h.elim hx.1.2 hx.2.2⟩
    · rintro y ⟨⟨h1, h2⟩, h3⟩
      exact ⟨⟨h1, fun h ↦ h3 (Or.inl h)⟩, ⟨h2, fun h ↦ h3 (Or.inr h)⟩⟩
  · refine eq_univ_of_forall fun x ↦ mem_sUnion.2 ⟨univ, ⟨univ, isOpen_univ, ∅,
      countable_empty, by simp⟩, mem_univ x⟩

/-- An open set of the Cantor topology minus a countable set is open. -/
theorem isOpen_basic {U : Set (ℕ → Bool)} (hU : IsOpen U) {K : Set Space} (hK : K.Countable) :
    IsOpen (toC ⁻¹' U \ K) :=
  GenerateOpen.basic _ ⟨U, hU, K, hK, rfl⟩

/-- The topology is finer than the Cantor topology. -/
theorem continuous_toC : Continuous toC :=
  continuous_def.2 fun U hU ↦ by simpa using isOpen_basic hU countable_empty

/-- Every neighbourhood of `x` contains a cylinder around `x` minus a countable set. -/
theorem exists_nhd {V : Set Space} (hV : IsOpen V) {x : Space} (hx : x ∈ V) :
    ∃ N, ∃ K : Set Space, K.Countable ∧
      ∀ z : Space, (∀ i < N, toC z i = toC x i) → z ∉ K → z ∈ V := by
  obtain ⟨_, ⟨U, hU, K, hK, rfl⟩, hxt, hsub⟩ := isTopologicalBasis.mem_nhds_iff.1 (hV.mem_nhds hx)
  obtain ⟨N, hN⟩ := exists_cylinder hU hxt.1
  exact ⟨N, K, hK, fun z hz hzK ↦ hsub ⟨hN _ hz, hzK⟩⟩

/-- The space is totally separated. -/
theorem totallySeparatedSpace : TotallySeparatedSpace Space := by
  refine totallySeparatedSpace_iff_exists_isClopen.2 fun x y hxy ↦ ?_
  obtain ⟨n, hn⟩ : ∃ n, toC x n ≠ toC y n := by
    by_contra h
    push Not at h
    exact hxy (funext h)
  refine ⟨toC ⁻¹' {z | z n = toC x n}, ?_, rfl, hn.symm⟩
  exact (isClopen_discrete {b : Bool | b = toC x n}).preimage
    ((continuous_apply n).comp continuous_toC)

/-- Translation by `a`. -/
def translate (a : ℕ → Bool) (z : Space) : Space := ofC fun n ↦ xor (toC z n) (a n)

/-- Translating twice by the same sequence is the identity. -/
theorem translate_translate (a : ℕ → Bool) (z : Space) : translate a (translate a z) = z := by
  funext n
  simp [translate, toC, ofC]

/-- Translations are continuous. -/
theorem continuous_translate (a : ℕ → Bool) : Continuous (translate a) := by
  refine continuous_generateFrom_iff.2 ?_
  rintro _ ⟨U, hU, K, hK, rfl⟩
  let g : (ℕ → Bool) → (ℕ → Bool) := fun z n ↦ xor (z n) (a n)
  have hg : Continuous g := continuous_pi fun n ↦
    (continuous_of_discreteTopology (f := fun b : Bool ↦ xor b (a n))).comp (continuous_apply n)
  have hinj : Function.Injective (translate a) := fun z w h ↦ by
    rw [← translate_translate a z, h, translate_translate]
  have : translate a ⁻¹' (toC ⁻¹' U \ K) = toC ⁻¹' (g ⁻¹' U) \ translate a ⁻¹' K := rfl
  rw [this]
  exact isOpen_basic (hU.preimage hg) (hK.preimage hinj)

/-- Translation as a homeomorphism. -/
def translateHomeomorph (a : ℕ → Bool) : Space ≃ₜ Space where
  toFun := translate a
  invFun := translate a
  left_inv := translate_translate a
  right_inv := translate_translate a
  continuous_toFun := continuous_translate a
  continuous_invFun := continuous_translate a

/-- The space is homogeneous. -/
theorem homogeneousSpace : HomogeneousSpace Space := by
  refine ⟨fun x y ↦ ⟨translateHomeomorph fun n ↦ xor (toC x n) (toC y n), ?_⟩⟩
  funext n
  simp [translateHomeomorph, translate, toC, ofC]

/-- The space is not regular. -/
theorem not_regularSpace : ¬ RegularSpace Space := by
  intro hreg
  let D : Set Space := range fun l : List Bool ↦ ofC fun i ↦ l.getD i false
  let x₀ : Space := ofC fun _ ↦ true
  have hDc : D.Countable := countable_range _
  have hx₀ : x₀ ∉ D := by
    rintro ⟨l, hl⟩
    have := congrFun hl l.length
    simp [x₀, ofC] at this
  have hD : IsClosed D := by
    have h := isOpen_basic isOpen_univ hDc
    rw [preimage_univ, ← compl_eq_univ_sdiff] at h
    exact isOpen_compl_iff.1 h
  obtain ⟨U, ⟨hU, hDU⟩, V, ⟨hx₀V, hV⟩, hUV⟩ :=
    ((hasBasis_nhdsSet D).disjoint_iff (nhds_basis_opens x₀)).1 (hreg.regular hD hx₀)
  obtain ⟨N, K, hK, hNV⟩ := exists_nhd hV hx₀V
  let d : Space := ofC fun i ↦ (List.replicate N true).getD i false
  have hdD : d ∈ D := ⟨_, rfl⟩
  obtain ⟨M, K', hK', hMU⟩ := exists_nhd hU (hDU hdD)
  obtain ⟨z, hz, hzK⟩ := exists_agree_notMem (toC d) (max N M)
    ((hK.union hK').image toC)
  have hzV : ofC z ∈ V := by
    refine hNV _ (fun i hi ↦ ?_) fun h ↦ hzK ⟨ofC z, Or.inl h, rfl⟩
    rw [show toC (ofC z) i = z i from rfl, hz i (lt_max_of_lt_left hi)]
    simp [d, x₀, toC, ofC, hi]
  have hzU : ofC z ∈ U := by
    refine hMU _ (fun i hi ↦ ?_) fun h ↦ hzK ⟨ofC z, Or.inr h, rfl⟩
    exact hz i (lt_max_of_lt_right hi)
  exact Set.disjoint_left.1 hUV hzU hzV

end TopologyByExample.CountableDeletionCantor
