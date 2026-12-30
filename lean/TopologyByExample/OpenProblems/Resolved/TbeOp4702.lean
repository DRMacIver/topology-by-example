/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ1
import TopologyByExample.OpenProblems.Resolved.Polyhedron
import TopologyByExample.OpenProblems.Resolved.SuspensionWeak
import Mathlib.Topology.TietzeExtension

/-!
# The extension preorder and equality of transfinite dimensions

Suppose every compact metrizable space admitting the first polyhedron as an
absolute extensor also admits the second. Glue the two at vertices. The wedge
is a polyhedron of the same extension type as the first and retracts onto
the second. Invariance under extension equivalence would thus give monotonicity
for the extension preorder.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Topology TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Resolved.TbeOp4702

open QagtPartQ1 WedgeAt

variable {m n p : ℕ} {K : Set (Finset (Fin m))} {J : Set (Finset (Fin n))}
  {T : Set (Finset (Fin p))}

private def faces (a : Fin m ↪ Fin p) (K : Set (Finset (Fin m))) : Set (Finset (Fin p)) :=
  {s | ∃ t ∈ K, s ⊆ t.map a}

private theorem faces_down {a : Fin m ↪ Fin p} {s t : Finset (Fin p)}
    (hs : s ∈ faces a K) (ht : t ⊆ s) : t ∈ faces a K := by
  obtain ⟨v, hv, he⟩ := hs
  exact ⟨v, hv, ht.trans he⟩

private theorem singleton_face (a : Fin m ↪ Fin p) (hK : IsSimplicialComplex m K) (i : Fin m) :
    {a i} ∈ faces a K :=
  ⟨{i}, hK.2.1 i, by simp⟩

private noncomputable def coord (a : Fin m ↪ Fin p) (x : Fin m → ℝ) :=
  Function.extend a x (fun _ ↦ 0)

private theorem on_arm (a : Fin m ↪ Fin p) (x : Fin m → ℝ) (i : Fin m) :
    coord a x (a i) = x i := a.injective.extend_apply _ _ _

private theorem off_arm {a : Fin m ↪ Fin p} (x : Fin m → ℝ) {i : Fin p} (h : i ∉ range a) :
    coord a x i = 0 := Function.extend_apply' _ _ _ h

private theorem coord_cont (a : Fin m ↪ Fin p) : Continuous (coord a) := by
  refine continuous_pi fun i ↦ ?_
  by_cases hi : i ∈ range a
  · obtain ⟨j, rfl⟩ := hi
    exact (continuous_apply j).congr fun x ↦ (on_arm a x j).symm
  · exact continuous_const.congr fun x ↦ (off_arm x hi).symm

private theorem coord_mem {a : Fin m ↪ Fin p} (h : faces a K ⊆ T) (x : GeomRealization K) :
    coord a x.val ∈ GeomRealization T := by
  obtain ⟨hn, hs, s, hsK, he⟩ := x.property
  refine ⟨fun i ↦ ?_, ?_, s.map a, h ⟨s, hsK, Finset.Subset.refl _⟩, fun i hi ↦ ?_⟩
  · by_cases hi : i ∈ range a
    · obtain ⟨j, rfl⟩ := hi
      rw [on_arm]
      exact hn j
    · exact (off_arm _ hi).symm.le
  · exact (Fintype.sum_of_injective a a.injective x.val (coord a x.val)
      (fun _ hi ↦ off_arm _ hi) (fun i ↦ (on_arm _ _ i).symm)).symm.trans hs
  · obtain ⟨j, rfl⟩ : i ∈ range a := by_contra fun h' ↦ hi (off_arm _ h')
    exact Finset.mem_map.2 ⟨j, he j (by rwa [on_arm] at hi), rfl⟩

private theorem coord_preimage {a : Fin m ↪ Fin p} {z : Fin p → ℝ}
    (hn : ∀ i, 0 ≤ z i) (hs : ∑ i, z i = 1) {s : Finset (Fin p)}
    (h : s ∈ faces a K) (he : ∀ i, z i ≠ 0 → i ∈ s) :
    ∃ x : GeomRealization K, coord a x.val = z := by
  obtain ⟨t, ht, hst⟩ := h
  have hz : ∀ i ∉ range a, z i = 0 := by
    intro i hi
    by_contra h'
    obtain ⟨j, _, rfl⟩ := Finset.mem_map.1 (hst (he i h'))
    exact hi (mem_range_self _)
  refine ⟨⟨z ∘ a, fun i ↦ hn (a i),
    (Fintype.sum_of_injective a a.injective (z ∘ a) z hz (fun _ ↦ rfl)).trans hs,
    t, ht, fun i hi ↦ ?_⟩, funext fun i ↦ ?_⟩
  · obtain ⟨j, hj, hji⟩ := Finset.mem_map.1 (hst (he (a i) hi))
    exact a.injective hji ▸ hj
  · by_cases hi : i ∈ range a
    · obtain ⟨j, rfl⟩ := hi
      exact on_arm _ _ _
    exact (off_arm _ hi).trans (hz _ hi).symm

private theorem coord_vert {a : Fin m ↪ Fin p} (hk : IsSimplicialComplex m K)
    (ht : IsSimplicialComplex p T) (i : Fin m) :
    coord a (Polyhedron.vert hk i).val = (Polyhedron.vert ht (a i)).val := by
  funext j
  by_cases hj : j ∈ range a
  · obtain ⟨l, rfl⟩ := hj
    simp only [on_arm, Polyhedron.vert_apply, EmbeddingLike.apply_eq_iff_eq]
  · rw [off_arm _ hj, Polyhedron.vert_apply, ite_eq_right (fun h ↦ hj ⟨i, h.symm⟩)]

private theorem coord_injective (a : Fin m ↪ Fin p) : Injective (coord a) := by
  intro x y h
  ext i
  exact (on_arm a x i).symm.trans ((congrFun h (a i)).trans (on_arm a y i))

private theorem arm_inter {a : Fin m ↪ Fin p} {b : Fin n ↪ Fin p}
    {i : Fin m} {j : Fin n} (h : ∀ l t, a l = b t → l = i ∧ t = j)
    (hk : IsSimplicialComplex m K) (x : GeomRealization K) (y : GeomRealization J)
    (hxy : coord a x.val = coord b y.val) : x = Polyhedron.vert hk i := by
  have h0 : ∀ l, l ≠ i → x.val l = 0 := by
    intro l hl
    rw [← on_arm a x.val l, hxy]
    exact off_arm _ fun ⟨t, ht⟩ ↦ hl (h l t ht.symm).1
  refine Subtype.ext (funext fun l ↦ ?_)
  rw [Polyhedron.vert_apply]
  by_cases hl : l = i
  · subst l
    rw [ite_eq_left rfl, ← x.property.2.1, Finset.sum_eq_single i]
    · exact fun t _ ↦ h0 t
    · simp
  · rw [ite_eq_right hl, h0 l hl]

variable {L M X : Type} [TopologicalSpace L] [TopologicalSpace M] [TopologicalSpace X]

private theorem wedgeHomeo {Z : Type} [TopologicalSpace Z] [T2Space Z]
    [CompactSpace L] [CompactSpace M] {a : L} {b : M} {f : L → Z} {g : M → Z}
    (hf : Continuous f) (hg : Continuous g) (hi : Injective f) (hj : Injective g)
    (he : f a = g b) (hint : ∀ x y, f x = g y → x = a)
    (hs : ∀ z, z ∈ range f ∪ range g) :
    Nonempty (WedgeAt L M a b ≃ₜ Z) := by
  let F : WedgeAt L M a b → Z := paste f g
  have hc : CompactSpace (WedgeAt L M a b) := by
    constructor
    rw [← WedgeAt.range_inl_union_range_inr]
    exact (isCompact_range WedgeAt.continuous_inl).union (isCompact_range WedgeAt.continuous_inr)
  have hl : ∀ x, F (inl x) = f x := paste_inl _ _
  have hr : ∀ y, F (inr y) = g y := paste_inr _ _ he
  have hcases : ∀ w : WedgeAt L M a b, w ∈ range inl ∪ range inr :=
    fun w ↦ WedgeAt.range_inl_union_range_inr.symm.subset (mem_univ w)
  have hcross : ∀ x y, F (inl x) = F (inr y) → inl (x₀ := a) (y₀ := b) x = inr y := by
    intro x y h
    rw [hl, hr] at h
    obtain rfl := hint x y h
    rw [inl_base, ← hj (he.symm.trans h), inr_base]
  have hb : Bijective F := by
    constructor
    · intro x y h
      rcases hcases x with ⟨u, rfl⟩ | ⟨u, rfl⟩ <;> rcases hcases y with ⟨v, rfl⟩ | ⟨v, rfl⟩
      · rw [hl, hl] at h
        rw [hi h]
      · exact hcross _ _ h
      · exact (hcross _ _ h.symm).symm
      · rw [hr, hr] at h
        rw [hj h]
    · intro z
      rcases hs z with ⟨x, rfl⟩ | ⟨y, rfl⟩
      · exact ⟨inl x, hl x⟩
      · exact ⟨inr y, hr y⟩
  exact ⟨Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective F hb)
    (continuous_paste hf hg he)⟩

private theorem wedgePoly [CompactSpace L] [CompactSpace M]
    (hL : IsCompactPolyhedron L) (hM : IsCompactPolyhedron M) :
    ∃ (a : L) (b : M), IsCompactPolyhedron (WedgeAt L M a b) := by
  obtain ⟨m, K, hk, ⟨e⟩⟩ := hL
  obtain ⟨n, J, hj, ⟨d⟩⟩ := hM
  cases m with
  | zero => exact (Nat.lt_irrefl _ hk.1).elim
  | succ m =>
  cases n with
  | zero => exact (Nat.lt_irrefl _ hj.1).elim
  | succ n =>
  let a : Fin (m + 1) ↪ Fin (m + n + 1) :=
    ⟨fun i ↦ ⟨i.val, by omega⟩, fun i j h ↦ Fin.ext (congrArg (@Fin.val (m+n+1)) h)⟩
  let b : Fin (n + 1) ↪ Fin (m + n + 1) :=
    ⟨fun i ↦ ⟨if i.val = 0 then 0 else m + i.val, by split <;> omega⟩, by
      intro i j h
      have hh := congrArg Fin.val h
      simp only at hh
      split_ifs at hh <;> omega⟩
  have hab : a 0 = b 0 := rfl
  have hint : ∀ i j, a i = b j → i = 0 ∧ j = 0 := by
    intro i j h
    have hh := congrArg Fin.val h
    change i.val = (if j.val = 0 then 0 else m + j.val) at hh
    rw [Fin.ext_iff, Fin.ext_iff, Fin.val_zero, Fin.val_zero]
    split at hh <;> omega
  let T := faces a K ∪ faces b J
  have ht : IsSimplicialComplex (m + n + 1) T := by
    refine ⟨by omega, fun i ↦ ?_, fun s hs t h ↦ hs.imp (fun h' ↦ faces_down h' h)
      (fun h' ↦ faces_down h' h)⟩
    by_cases hi : i.val ≤ m
    · exact Or.inl (singleton_face a hk ⟨i.val, by omega⟩)
    let j : Fin (n + 1) := ⟨i.val - m, by omega⟩
    have hbj : b j = i := by
      apply Fin.ext
      change (if i.val - m = 0 then 0 else m + (i.val - m)) = i.val
      split <;> omega
    rw [← hbj]
    exact Or.inr (singleton_face b hj j)
  let f : L → GeomRealization T := fun x ↦ ⟨coord a (e x).val,
    coord_mem (a := a) subset_union_left (e x)⟩
  let g : M → GeomRealization T := fun x ↦ ⟨coord b (d x).val,
    coord_mem (a := b) subset_union_right (d x)⟩
  refine ⟨e.symm (Polyhedron.vert hk 0), d.symm (Polyhedron.vert hj 0), _, T, ht,
    wedgeHomeo (f := f) (g := g)
      (((coord_cont a).comp (continuous_subtypeVal.comp e.continuous)).subtype_mk _)
      (((coord_cont b).comp (continuous_subtypeVal.comp d.continuous)).subtype_mk _)
      (fun x y h ↦ e.injective (Subtype.ext (coord_injective a (congrArg Subtype.val h))))
      (fun x y h ↦ d.injective (Subtype.ext (coord_injective b (congrArg Subtype.val h))))
      ?_ ?_ ?_⟩
  · refine Subtype.ext ?_
    simp only [f, g, e.apply_symm_apply, d.apply_symm_apply]
    rw [coord_vert hk ht, coord_vert hj ht, hab]
  · intro x y hxy
    apply e.injective
    rw [e.apply_symm_apply]
    exact arm_inter hint hk (e x) (d y) (congrArg Subtype.val hxy)
  · rintro ⟨z, hn, hs, s, (ha | hb), he⟩
    · obtain ⟨x, hx⟩ := coord_preimage hn hs ha he
      exact Or.inl ⟨e.symm x, Subtype.ext (by simp [f, hx])⟩
    · obtain ⟨y, hy⟩ := coord_preimage hn hs hb he
      exact Or.inr ⟨d.symm y, Subtype.ext (by simp [g, hy])⟩


private theorem wedgeAE [NormalSpace X] [MetrizableSpace L] [MetrizableSpace M]
    (a : L) (b : M) (hl : IsAbsExtensor X L) (hm : IsAbsExtensor X M) :
    IsAbsExtensor X (WedgeAt L M a b) := by
  let := metrizableSpaceMetric L
  let := metrizableSpaceMetric M
  let D : WedgeAt L M a b → ℝ := paste (fun x ↦ dist x a) (fun y ↦ -dist y b)
  have hd : Continuous D := continuous_paste (continuous_id.dist continuous_const)
    (continuous_id.dist continuous_const).neg (by simp)
  have hz : ∀ z, D z = 0 → z = glue := by
    rintro (_ | ⟨x, hx⟩ | ⟨y, hy⟩) h
    · rfl
    · exact (hx (dist_eq_zero.mp h)).elim
    · exact (hy (dist_eq_zero.mp (neg_eq_zero.mp h))).elim
  intro F hF f hf
  obtain ⟨t, ht⟩ := ContinuousMap.exists_restrict_eq hF ⟨D ∘ f, hd.comp hf⟩
  have htf : ∀ x : F, t x = D (f x) := DFunLike.congr_fun ht
  let Z := {x | t x = 0}
  have hZ : IsClosed Z := isClosed_eq t.continuous continuous_const
  classical
  let h : X → WedgeAt L M a b := fun x ↦ if hx : x ∈ F then f ⟨x, hx⟩ else glue
  have hhF : ContinuousOn h F := by
    rw [continuousOn_iff_continuous_domRestrict]
    exact hf.congr fun x ↦ by simp [h]
  have hhZ : EqOn h (fun _ ↦ glue) Z := by
    intro x hx
    by_cases hxF : x ∈ F
    · exact (dite_eq_left hxF).trans (hz _ ((htf ⟨x, hxF⟩).symm.trans hx))
    · exact dite_eq_right hxF
  have hh := hhF.union_of_isClosed (continuousOn_const.congr hhZ) hF hZ
  obtain ⟨u, hu, hue⟩ := hl _ (hF.union hZ) _
    (continuous_retractLeft.comp_continuousOn hh).domRestrict
  obtain ⟨v, hv, hve⟩ := hm _ (hF.union hZ) _
    (continuous_retractRight.comp_continuousOn hh).domRestrict
  have h₁ : ∀ x ∈ F ∪ Z, u x = retractLeft (h x) := fun x hx ↦ hue ⟨x, hx⟩
  have h₂ : ∀ x ∈ F ∪ Z, v x = retractRight (h x) := fun x hx ↦ hve ⟨x, hx⟩
  refine ⟨fun x ↦ if 0 ≤ t x then inl (u x) else inr (v x), continuous_if ?_
    (WedgeAt.continuous_inl.comp hu).continuousOn (WedgeAt.continuous_inr.comp hv).continuousOn,
    fun x ↦ ?_⟩
  · intro x hx
    have hzx : x ∈ Z := Eq.symm (frontier_le_subset_eq continuous_const t.continuous hx)
    simp only [h₁ x (Or.inr hzx), h₂ x (Or.inr hzx), hhZ hzx, retractLeft, retractRight,
      inl_base, inr_base]
  · have hhx : h x = f x := dite_eq_left x.property
    simp only [h₁ _ (Or.inl x.property), h₂ _ (Or.inl x.property), hhx, htf x]
    rcases f x with _ | ⟨i, hi⟩ | ⟨j, hj⟩
    · simp [retractLeft, retractRight]
    · simp only [D, paste, retractLeft, ite_eq_left (show 0 ≤ dist i a from dist_nonneg),
        inl_of_ne hi]
    · simp only [D, paste, retractRight,
        ite_eq_right (show ¬ 0 ≤ -dist j b from not_le.2 (neg_neg_of_pos (dist_pos.2 hj))),
        inr_of_ne hj]


private theorem pullRank {A B : Type} {M : Set (Set A)} {N : Set (Set B)}
    (f : A → B) (hf : Injective f) (he : ∀ s ∈ M, f '' s ∈ N) {α : Ordinal.{0}}
    (h : BorstOrdLe N α) : BorstOrdLe M α := by
  obtain ⟨r, h₀, hp, hd⟩ := h
  have step : ∀ s : Set A, (∃ t : Set A, t.Finite ∧ t.Nonempty ∧ Disjoint s t ∧ s ∪ t ∈ M) →
      ∃ t : Set B, t.Finite ∧ t.Nonempty ∧ Disjoint (f '' s) t ∧ f '' s ∪ t ∈ N := by
    rintro s ⟨t, ht, hn, hst, hm⟩
    exact ⟨f '' t, ht.image f, hn.image f,
      hst.image hf.injOn subset_union_left subset_union_right, by
      rw [← image_union]
      exact he _ hm⟩
  refine ⟨fun s ↦ r (f '' s), by simpa using h₀, fun s hs h' ↦ hp _ (hs.image f) (step s h'),
    fun s a hs ha h' ↦ ?_⟩
  simp only [image_insert_eq]
  have ht := step _ h'
  rw [image_insert_eq] at ht
  exact hd _ _ (hs.image f) (fun ⟨b, hb, hba⟩ ↦ ha (hf hba ▸ hb)) ht

private def post (f : L → M) (hf : Continuous f) (p : PartialContMap X L) :
    PartialContMap X M := ⟨⟨p.val.1, f ∘ p.val.2⟩, p.property.1, hf.comp p.property.2⟩

private theorem rankRetract {f : L → M} {g : M → L} (hf : Continuous f) (hg : Continuous g)
    (hgf : LeftInverse g f) {α : Ordinal.{0}} (h : TrLDimLe α M X) : TrLDimLe α L X := by
  have hi : LeftInverse (post (X := X) g hg) (post f hf) := by
    rintro ⟨⟨F, φ⟩, hF, hφ⟩
    exact Subtype.ext (congrArg (Sigma.mk F) (funext fun x ↦ hgf (φ x)))
  refine pullRank (post f hf) hi.injective ?_ h
  rintro s ⟨hs, hn, he⟩
  refine ⟨hs.image _, hn.image _, ?_⟩
  rintro k e ⟨U, hu, hc, hv⟩
  let b := Equiv.Set.imageOfInjOn (post f hf) s hi.injective.injOn
  have hval : ∀ i, (e i).val = post f hf (b.symm (e i)).val := fun i ↦
    congrArg Subtype.val (b.apply_symm_apply _).symm
  apply he k (e.trans b.symm)
  refine ⟨U, fun i ↦ ⟨(hu i).1, ?_⟩, hc, fun i ↦ ?_⟩
  · have h' := (hu i).2
    simp only [hval] at h'
    exact h'
  · have h' := hv i
    dsimp only at h'
    rw [hval i] at h'
    obtain ⟨v, hvc, hve⟩ := h'
    exact ⟨g ∘ v, hg.comp hvc, fun x hx hxu ↦
      (congrArg g (hve x hx hxu)).trans (hgf _)⟩

/-- The two extension questions about transfinite dimension have the same answer. -/
public theorem equivalent : FedorchukExtEquivPreservesTrLDim ↔
    FedorchukExtPreorderReversesTrLDim := by
  constructor
  · intro h L M X _ _ _ α hL hM hle hc hm ht
    have hl := OrdinaryPolyhedra.isANRCompact_of_isCompactPolyhedron hL
    have hr := OrdinaryPolyhedra.isANRCompact_of_isCompactPolyhedron hM
    have := hl.2.1
    have := hr.2.1
    have := hl.2.2.1
    have := hr.2.2.1
    obtain ⟨a, b, hw⟩ := wedgePoly hL hM
    have h₁ : ExtLe L (WedgeAt L M a b) :=
      fun Y _ hY hY' hA ↦ wedgeAE a b hA (hle Y hY hY' hA)
    have h₂ : ExtLe (WedgeAt L M a b) L := by
      intro Y _ _ _ hA F hF p hp
      obtain ⟨q, hq, he⟩ := hA F hF (inl ∘ p) (WedgeAt.continuous_inl.comp hp)
      exact ⟨retractLeft ∘ q, continuous_retractLeft.comp hq,
        fun x ↦ (congrArg retractLeft (he x)).trans (retractLeft_inl _)⟩
    exact rankRetract WedgeAt.continuous_inr continuous_retractRight retractRight_inr
      ((h L _ X α hL hw h₁ h₂ hc hm).1 ht)
  · intro h L M X _ _ _ α hL hM h₁ h₂ hc hm
    exact ⟨h L M X α hL hM h₁ hc hm, h M L X α hM hL h₂ hc hm⟩

end TopologyByExample.OpenProblems.Resolved.TbeOp4702
