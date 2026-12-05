import Engelking.Glossary.Ch2
import Engelking.Ch1.S1_4.I1_4_13

open Set Topology

namespace Engelking

universe u

/-- Two-factor core of the argument. Using the neighbourhood form of closedness (1.4.13) for
`f₁` and `f₂` in turn, with regularity of `Y₂` supplying a closed neighbourhood in between. -/
theorem pair_closed_aux {X : Type u} [TopologicalSpace X]
    {Y₁ Y₂ : Type u} [TopologicalSpace Y₁] [TopologicalSpace Y₂]
    {f₁ : X → Y₁} {f₂ : X → Y₂} (hf₁ : IsClosedMapping f₁) (hf₂ : IsClosedMapping f₂)
    (hY₁ : T1Space Y₁) (hY₂ : IsRegularSpace Y₂) :
    IsClosedMapping (fun x => (f₁ x, f₂ x)) := by
  have hc1 : Continuous f₁ := hf₁.1
  have hc2 : Continuous f₂ := hf₂.1
  have hreg : RegularSpace Y₂ := (isRegularSpace_iff.1 hY₂).2
  refine (isClosedMapping_iff_forall_nbhd_preimage_subset (hc1.prodMk hc2)).mpr ?_
  rintro ⟨y₁, y₂⟩ U hU hsub
  -- points outside `U` lying over `y₁`; closed because points are closed (T₁)
  have hC1 : IsClosed (Uᶜ ∩ f₁ ⁻¹' {y₁}) :=
    hU.isClosed_compl.inter (isClosed_singleton.preimage hc1)
  have hfib1 : f₂ ⁻¹' {y₂} ⊆ (Uᶜ ∩ f₁ ⁻¹' {y₁})ᶜ := by
    intro x hx hC
    have h1 : f₁ x = y₁ := hC.2
    have h2 : f₂ x = y₂ := hx
    have hp : x ∈ (fun x => (f₁ x, f₂ x)) ⁻¹' {(y₁, y₂)} := by
      show (f₁ x, f₂ x) = (y₁, y₂)
      rw [h1, h2]
    exact hC.1 (hsub hp)
  obtain ⟨V2, hV2, hpre2⟩ :=
    (isClosedMapping_iff_forall_nbhd_preimage_subset hc2).mp hf₂ y₂ _ hC1.isOpen_compl hfib1
  -- regularity: an open `O ∋ y₂` whose closure lies in `V2`
  obtain ⟨K, hKnhd, hKcl, hKsub⟩ := exists_mem_nhds_isClosed_subset (hV2.1.mem_nhds hV2.2)
  obtain ⟨O, hOo, hyO, hclO⟩ : ∃ O : Set Y₂, IsOpen O ∧ y₂ ∈ O ∧ closure O ⊆ V2 :=
    ⟨interior K, isOpen_interior, mem_interior_iff_mem_nhds.2 hKnhd,
      (closure_minimal interior_subset hKcl).trans hKsub⟩
  have hC2 : IsClosed (Uᶜ ∩ f₂ ⁻¹' closure O) :=
    hU.isClosed_compl.inter (isClosed_closure.preimage hc2)
  have hfib2 : f₁ ⁻¹' {y₁} ⊆ (Uᶜ ∩ f₂ ⁻¹' closure O)ᶜ := by
    intro x hx hC
    have hcl' : f₂ x ∈ closure O := hC.2
    have hx2 : f₂ x ∈ V2 := hclO hcl'
    exact hpre2 (show x ∈ f₂ ⁻¹' V2 from hx2) ⟨hC.1, hx⟩
  obtain ⟨V1, hV1, hpre1⟩ :=
    (isClosedMapping_iff_forall_nbhd_preimage_subset hc1).mp hf₁ y₁ _ hC2.isOpen_compl hfib2
  refine ⟨V1 ×ˢ O, ⟨hV1.1.prod hOo, Set.mk_mem_prod hV1.2 hyO⟩, ?_⟩
  intro x hx
  obtain ⟨h1, h2⟩ := hx
  by_contra hxU
  exact hpre1 (show x ∈ f₁ ⁻¹' V1 from h1) ⟨hxU, subset_closure h2⟩

/-- A homeomorphism carries closed mappings to closed mappings. -/
theorem isClosedMapping_homeomorph_comp {X Z W : Type u} [TopologicalSpace X]
    [TopologicalSpace Z] [TopologicalSpace W] (h : Z ≃ₜ W) {g : X → Z}
    (hg : IsClosedMapping g) : IsClosedMapping (h ∘ g) :=
  ⟨h.continuous.comp hg.1, fun A hA => by
    rw [Set.image_comp]
    exact h.isClosedMap _ (hg.2 A hA)⟩

/-- Splitting off the first coordinate: `Y 0 × (∏ i, Y (i+1)) ≃ₜ ∏ i, Y i`. -/
def finConsHomeo {m : ℕ} (Y : Fin (m + 1) → Type u) [∀ i, TopologicalSpace (Y i)] :
    Y 0 × (∀ i : Fin m, Y i.succ) ≃ₜ ∀ i, Y i where
  toEquiv := Fin.consEquiv Y
  continuous_toFun := by
    refine continuous_pi fun i => ?_
    induction i using Fin.cases with
    | zero => exact continuous_fst
    | succ j => exact (continuous_apply j).comp continuous_snd
  continuous_invFun :=
    (continuous_apply 0).prodMk (continuous_pi fun j => continuous_apply j.succ)

/-- A product of regular spaces is regular (the empty product included). -/
theorem isRegularSpace_pi_aux {m : ℕ} (Z : Fin m → Type u) [∀ i, TopologicalSpace (Z i)]
    (h : ∀ i, IsRegularSpace (Z i)) : IsRegularSpace (∀ i, Z i) := by
  have : ∀ i, T1Space (Z i) := fun i => (isRegularSpace_iff.1 (h i)).1
  have : ∀ i, RegularSpace (Z i) := fun i => (isRegularSpace_iff.1 (h i)).2
  exact isRegularSpace_iff.2 ⟨inferInstance, inferInstance⟩

/-- The diagonal into an empty product is closed: its codomain has one point. -/
theorem closed_diagonal_fin_zero {X : Type u} [TopologicalSpace X] (Y : Fin 0 → Type u)
    [∀ i, TopologicalSpace (Y i)] (g : ∀ i, X → Y i) : IsClosedMapping (diagonalMap g) := by
  have : ∀ i : Fin 0, T1Space (Y i) := fun i => i.elim0
  have hsub : Subsingleton (∀ i : Fin 0, Y i) := ⟨fun a b => funext fun i => i.elim0⟩
  refine ⟨?_, fun A _ => ?_⟩
  · have hconst : diagonalMap g = fun _ => (fun i : Fin 0 => i.elim0) :=
      funext fun x => Subsingleton.elim _ _
    rw [hconst]
    exact continuous_const
  · exact (Set.subsingleton_of_subsingleton (s := diagonalMap g '' A)).isClosed

/-- One step of the induction: the diagonal of `m + 1` maps is the pair `(f 0, tail diagonal)`
followed by the homeomorphism splitting off the first coordinate. -/
theorem diagonal_closed_step {X : Type u} [TopologicalSpace X] {m : ℕ}
    (Y : Fin (m + 1) → Type u) [∀ i, TopologicalSpace (Y i)] (f : ∀ i, X → Y i)
    (hf : ∀ i, IsClosedMapping (f i)) (hT1 : T1Space (Y 0))
    (hreg : ∀ i : Fin (m + 1), i ≠ 0 → IsRegularSpace (Y i))
    (htail : IsClosedMapping (diagonalMap (fun i : Fin m => f i.succ))) :
    IsClosedMapping (diagonalMap f) := by
  have hZ : IsRegularSpace (∀ i : Fin m, Y i.succ) :=
    isRegularSpace_pi_aux (fun i : Fin m => Y i.succ)
      (fun i => hreg i.succ (Fin.succ_ne_zero i))
  have hp := pair_closed_aux (hf 0) htail hT1 hZ
  have heq : diagonalMap f =
      (finConsHomeo Y) ∘ (fun x => (f 0 x, diagonalMap (fun i : Fin m => f i.succ) x)) := by
    funext x
    funext i
    induction i using Fin.cases with
    | zero => rfl
    | succ j => rfl
  rw [heq]
  exact isClosedMapping_homeomorph_comp (finConsHomeo Y) hp

/-- Induction on the number of factors, with the first factor `T₁` and the others regular. -/
theorem diagonal_closed_aux {X : Type u} [TopologicalSpace X] (n : ℕ) :
    ∀ (Y : Fin (n + 1) → Type u) [∀ i, TopologicalSpace (Y i)] (f : ∀ i, X → Y i),
      (∀ i, IsClosedMapping (f i)) → T1Space (Y 0) →
      (∀ i : Fin (n + 1), i ≠ 0 → IsRegularSpace (Y i)) → IsClosedMapping (diagonalMap f) := by
  induction n with
  | zero =>
    intro Y _ f hf hT1 hreg
    exact diagonal_closed_step Y f hf hT1 hreg
      (closed_diagonal_fin_zero (fun i : Fin 0 => Y i.succ) (fun i => f i.succ))
  | succ m ih =>
    intro Y _ f hf hT1 hreg
    have hT1' : T1Space (Y (Fin.succ 0)) :=
      (isRegularSpace_iff.1 (hreg (Fin.succ 0) (Fin.succ_ne_zero 0))).1
    exact diagonal_closed_step Y f hf hT1 hreg
      (ih (fun i => Y i.succ) (fun i => f i.succ) (fun i => hf i.succ) hT1'
        (fun i hi => hreg i.succ (Fin.succ_ne_zero i)))

/-- Engelking 2.3.30. The diagonal of finitely many closed mappings `f_i : X → Y_i`, where `Y_1`
is a `T₁`-space and `Y_2, …, Y_k` are `T₃`-spaces (regular spaces in the book's sense), is a closed
mapping. The index `0` of `Fin k` plays the role of the book's index `1`. -/
theorem isClosedMapping_diagonalMap_of_t1_regular {k : ℕ} (hk : 0 < k) {X : Type u}
    [TopologicalSpace X] (Y : Fin k → Type u) [∀ i, TopologicalSpace (Y i)]
    (f : ∀ i, X → Y i) (hf : ∀ i, IsClosedMapping (f i))
    (hY₁ : T1Space (Y ⟨0, hk⟩)) (hY : ∀ i : Fin k, i ≠ ⟨0, hk⟩ → IsRegularSpace (Y i)) :
    IsClosedMapping (diagonalMap f) := by
  cases k with
  | zero => exact absurd hk (Nat.lt_irrefl 0)
  | succ m =>
    have e : (⟨0, hk⟩ : Fin (m + 1)) = 0 := Fin.ext rfl
    have hY₁' : T1Space (Y 0) := by
      rw [← e]
      exact hY₁
    have hY' : ∀ i : Fin (m + 1), i ≠ 0 → IsRegularSpace (Y i) := fun i hi =>
      hY i (by rw [e]; exact hi)
    exact diagonal_closed_aux m Y f hf hY₁' hY'

/-- Engelking 2.3.30 (the two-factor case used in the proof). For closed mappings
`f₁ : X → Y₁` and `f₂ : X → Y₂`, where `Y₁` is a `T₁`-space and `Y₂` is a `T₃`-space (regular in
the book's sense), the diagonal `x ↦ (f₁ x, f₂ x)` into `Y₁ × Y₂` is a closed mapping. -/
theorem isClosedMapping_pair_of_t1_regular {X : Type u} [TopologicalSpace X]
    {Y₁ Y₂ : Type u} [TopologicalSpace Y₁] [TopologicalSpace Y₂]
    {f₁ : X → Y₁} {f₂ : X → Y₂} (hf₁ : IsClosedMapping f₁) (hf₂ : IsClosedMapping f₂)
    (hY₁ : T1Space Y₁) (hY₂ : IsRegularSpace Y₂) :
    IsClosedMapping (fun x => (f₁ x, f₂ x)) :=
  pair_closed_aux hf₁ hf₂ hY₁ hY₂

end Engelking
