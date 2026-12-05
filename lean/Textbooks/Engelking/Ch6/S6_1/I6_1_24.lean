import Engelking.Glossary.Ch6
open Set Topology Filter
namespace Engelking

universe u

/-! ### Helpers

`seg i` is the segment `[0,1] × {1/i}`. Both spaces of the item (`example624Set` and
`example624ReplacedSet`) contain every segment, and every other point of them lies on the line `y = 0`.
The helpers are stated for an arbitrary set `S` with these two properties. -/

private noncomputable def seg (i : ℕ+) : Set (ℝ × ℝ) := Icc (0 : ℝ) 1 ×ˢ {1 / (i : ℝ)}

private lemma mem_seg {i : ℕ+} {r : ℝ × ℝ} :
    r ∈ seg i ↔ r.1 ∈ Icc (0 : ℝ) 1 ∧ r.2 = 1 / (i : ℝ) := by
  simp [seg]

private lemma isClosed_seg (i : ℕ+) : IsClosed (seg i) :=
  isClosed_Icc.prod isClosed_singleton

private lemma isPreconnected_seg (i : ℕ+) : IsPreconnected (seg i) :=
  isPreconnected_Icc.prod isPreconnected_singleton

private lemma one_div_pos_nat (i : ℕ+) : (0 : ℝ) < 1 / (i : ℝ) :=
  one_div_pos.2 (Nat.cast_pos.mpr i.pos)

private lemma succPNat_cast (n : ℕ) : ((n.succPNat : ℕ+) : ℝ) = (n : ℝ) + 1 := by
  simp [Nat.succPNat_coe]

private lemma exists_nat_of_pnat (j : ℕ+) : ∃ n : ℕ, (j : ℝ) = (n : ℝ) + 1 :=
  ⟨j.natPred, by exact_mod_cast (PNat.natPred_add_one j).symm⟩

/-- The window `(1/(i+1), 1/i + 1/(i(i+1)))` contains `1/j` only when `j = i`. -/
private lemma idx_eq_of_window (i j : ℕ+)
    (h1 : 1 / ((i : ℝ) + 1) < 1 / (j : ℝ))
    (h2 : 1 / (j : ℝ) < 1 / (i : ℝ) + 1 / ((i : ℝ) * ((i : ℝ) + 1))) : j = i := by
  have hi : (0 : ℝ) < (i : ℝ) := Nat.cast_pos.mpr i.pos
  have hj : (0 : ℝ) < (j : ℝ) := Nat.cast_pos.mpr j.pos
  have hjle : (j : ℝ) < (i : ℝ) + 1 := (one_div_lt_one_div (by positivity) hj).1 h1
  have hjle' : (j : ℕ) ≤ (i : ℕ) := by
    have : (j : ℕ) < (i : ℕ) + 1 := by exact_mod_cast hjle
    omega
  rcases lt_or_eq_of_le hjle' with hlt | heq
  · exfalso
    have hlt' : (j : ℝ) + 1 ≤ (i : ℝ) := by
      have : (j : ℕ) + 1 ≤ (i : ℕ) := hlt
      exact_mod_cast this
    have hsum : 1 / (i : ℝ) + 1 / ((i : ℝ) * ((i : ℝ) + 1))
        = ((i : ℝ) + 2) / ((i : ℝ) * ((i : ℝ) + 1)) := by
      have hi' : (i : ℝ) ≠ 0 := hi.ne'
      have hi1 : (i : ℝ) + 1 ≠ 0 := by positivity
      field_simp
      ring
    have hle : ((i : ℝ) + 2) / ((i : ℝ) * ((i : ℝ) + 1)) ≤ 1 / (j : ℝ) := by
      rw [div_le_div_iff₀ (mul_pos hi (by linarith)) hj]
      nlinarith [mul_le_mul_of_nonneg_left hlt' hi.le]
    linarith
  · exact PNat.coe_injective heq

/-- The segment `I_i` is clopen in any `S` whose points have the shape of the item's spaces. -/
private lemma seg_isClopen (S : Set (ℝ × ℝ))
    (hcov : ∀ r ∈ S, r.1 ∈ Icc (0 : ℝ) 1 ∧ (r.2 = 0 ∨ ∃ j : ℕ+, r.2 = 1 / (j : ℝ)))
    (i : ℕ+) : IsClopen (Subtype.val ⁻¹' seg i : Set S) := by
  have hiR : (0 : ℝ) < (i : ℝ) := Nat.cast_pos.mpr i.pos
  have hlo : (0 : ℝ) < 1 / ((i : ℝ) + 1) := one_div_pos.2 (by linarith)
  have hpos : (0 : ℝ) < 1 / ((i : ℝ) * ((i : ℝ) + 1)) :=
    one_div_pos.2 (mul_pos hiR (by linarith))
  have hlt : 1 / ((i : ℝ) + 1) < 1 / (i : ℝ) := one_div_lt_one_div_of_lt hiR (by linarith)
  have hwin : 1 / (i : ℝ) < 1 / (i : ℝ) + 1 / ((i : ℝ) * ((i : ℝ) + 1)) := by linarith
  have hset : (Subtype.val ⁻¹' seg i : Set S) =
      Subtype.val ⁻¹' (Prod.snd ⁻¹' Ioo (1 / ((i : ℝ) + 1))
        (1 / (i : ℝ) + 1 / ((i : ℝ) * ((i : ℝ) + 1)))) := by
    ext r
    constructor
    · intro hr
      have hr' : (r : ℝ × ℝ) ∈ seg i := hr
      have h2 := (mem_seg.1 hr').2
      show (r : ℝ × ℝ).2 ∈ Ioo _ _
      rw [mem_Ioo, h2]
      exact ⟨hlt, hwin⟩
    · intro hr
      have hr' : (r : ℝ × ℝ).2 ∈ Ioo (1 / ((i : ℝ) + 1))
          (1 / (i : ℝ) + 1 / ((i : ℝ) * ((i : ℝ) + 1))) := hr
      rw [mem_Ioo] at hr'
      obtain ⟨hlo', hhi'⟩ := hr'
      rcases (hcov (r : ℝ × ℝ) r.property).2 with h0 | ⟨j, hj⟩
      · exfalso
        rw [h0] at hlo'
        linarith
      · rw [hj] at hlo' hhi'
        have hji : j = i := idx_eq_of_window i j hlo' hhi'
        subst hji
        exact mem_seg.2 ⟨(hcov (r : ℝ × ℝ) r.property).1, hj⟩
  unfold IsClopen
  refine ⟨(isClosed_seg i).preimage continuous_subtype_val, ?_⟩
  rw [hset]
  exact IsOpen.preimage continuous_subtype_val (IsOpen.preimage continuous_snd isOpen_Ioo)

private lemma seg_preconnected_sub (S : Set (ℝ × ℝ)) (i : ℕ+) (hi : seg i ⊆ S) :
    IsPreconnected (Subtype.val ⁻¹' seg i : Set S) := by
  rw [← Topology.IsInducing.subtypeVal.isPreconnected_image, Subtype.image_preimage_coe,
    inter_eq_right.2 hi]
  exact isPreconnected_seg i

/-- The component of a point of a segment is the whole segment (inside the subspace). -/
private lemma seg_component (S : Set (ℝ × ℝ))
    (hcov : ∀ r ∈ S, r.1 ∈ Icc (0 : ℝ) 1 ∧ (r.2 = 0 ∨ ∃ j : ℕ+, r.2 = 1 / (j : ℝ)))
    (i : ℕ+) (hi : seg i ⊆ S) (p : S) (hp : (p : ℝ × ℝ) ∈ seg i) :
    connectedComponent p = Subtype.val ⁻¹' seg i := by
  apply Subset.antisymm
  · exact (seg_isClopen S hcov i).connectedComponent_subset hp
  · exact (seg_preconnected_sub S i hi).subset_connectedComponent hp

/-- A point of the component of a point on the line `y = 0` also lies on `y = 0`. -/
private lemma snd_zero_of_mem_comp (S : Set (ℝ × ℝ))
    (hcov : ∀ r ∈ S, r.1 ∈ Icc (0 : ℝ) 1 ∧ (r.2 = 0 ∨ ∃ j : ℕ+, r.2 = 1 / (j : ℝ)))
    (x q : S) (hx : (x : ℝ × ℝ).2 = 0) (hq : q ∈ connectedComponent x) :
    (q : ℝ × ℝ).2 = 0 := by
  rcases (hcov (q : ℝ × ℝ) q.property).2 with h0 | ⟨i, hi⟩
  · exact h0
  · exfalso
    have hqi : (q : ℝ × ℝ) ∈ seg i := mem_seg.2 ⟨(hcov (q : ℝ × ℝ) q.property).1, hi⟩
    have hxC : x ∈ connectedComponent q := by
      rw [← connectedComponent_eq hq]
      exact mem_connectedComponent
    have hxF : (x : ℝ × ℝ) ∈ seg i :=
      (seg_isClopen S hcov i).connectedComponent_subset hqi hxC
    have h2 := (mem_seg.1 hxF).2
    rw [hx] at h2
    linarith [one_div_pos_nat i]

/-- Components of points on the line `y = 0` are separated by the line `x = 1/2`. -/
private lemma sep_of_comp (S : Set (ℝ × ℝ))
    (hcov : ∀ r ∈ S, r.1 ∈ Icc (0 : ℝ) 1 ∧ (r.2 = 0 ∨ ∃ j : ℕ+, r.2 = 1 / (j : ℝ)))
    (hmid : ∀ r ∈ S, r.2 = 0 → r.1 ≠ 1 / 2)
    (x : S) (hx : (x : ℝ × ℝ).2 = 0) (q : S) (hq : q ∈ connectedComponent x) :
    ((q : ℝ × ℝ).1 < 1 / 2 ↔ (x : ℝ × ℝ).1 < 1 / 2) := by
  have hU : IsOpen {r : S | (r : ℝ × ℝ).1 < 1 / 2} :=
    isOpen_lt (continuous_fst.comp continuous_subtype_val) continuous_const
  have hV : IsOpen {r : S | 1 / 2 < (r : ℝ × ℝ).1} :=
    isOpen_lt continuous_const (continuous_fst.comp continuous_subtype_val)
  have hdisj : Disjoint {r : S | (r : ℝ × ℝ).1 < 1 / 2} {r : S | 1 / 2 < (r : ℝ × ℝ).1} := by
    rw [Set.disjoint_left]
    intro r h1 h2
    have h1' : (r : ℝ × ℝ).1 < 1 / 2 := h1
    have h2' : 1 / 2 < (r : ℝ × ℝ).1 := h2
    exact lt_asymm h1' h2'
  have hcover : connectedComponent x ⊆
      {r : S | (r : ℝ × ℝ).1 < 1 / 2} ∪ {r : S | 1 / 2 < (r : ℝ × ℝ).1} := by
    intro r hr
    have h0 := snd_zero_of_mem_comp S hcov x r hx hr
    rcases lt_or_gt_of_ne (hmid (r : ℝ × ℝ) r.property h0) with h | h
    · exact Or.inl h
    · exact Or.inr h
  have hxC : x ∈ connectedComponent x := mem_connectedComponent
  rcases (isPreconnected_connectedComponent (x := x)).subset_or_subset hU hV hdisj hcover with
    hsub | hsub
  · have hxU : (x : ℝ × ℝ).1 < 1 / 2 := hsub hxC
    exact ⟨fun _ => hxU, fun _ => hsub hq⟩
  · have hxV : 1 / 2 < (x : ℝ × ℝ).1 := hsub hxC
    have hqV : 1 / 2 < (q : ℝ × ℝ).1 := hsub hq
    exact ⟨fun h => (lt_asymm h hqV).elim, fun h => (lt_asymm h hxV).elim⟩

/-- Every clopen set containing `x = (0,0)` contains `y = (1,0)`: it contains the segments `I_{n+1}`
for large `n`, hence their limit `y`. -/
private lemma quasi_bottom (S : Set (ℝ × ℝ)) (hseg : ∀ i : ℕ+, seg i ⊆ S)
    (x y : S) (hx : (x : ℝ × ℝ) = (0, 0)) (hy : (y : ℝ × ℝ) = (1, 0))
    (F : Set S) (hF : IsClopen F) (hxF : x ∈ F) : y ∈ F := by
  have hu_mem : ∀ n : ℕ, ((0 : ℝ), 1 / ((n : ℝ) + 1)) ∈ S := fun n =>
    hseg n.succPNat (mem_seg.2 ⟨⟨le_refl _, zero_le_one⟩, by rw [succPNat_cast]⟩)
  have hv_mem : ∀ n : ℕ, ((1 : ℝ), 1 / ((n : ℝ) + 1)) ∈ S := fun n =>
    hseg n.succPNat (mem_seg.2 ⟨⟨zero_le_one, le_refl _⟩, by rw [succPNat_cast]⟩)
  let u : ℕ → S := fun n => ⟨((0 : ℝ), 1 / ((n : ℝ) + 1)), hu_mem n⟩
  let v : ℕ → S := fun n => ⟨((1 : ℝ), 1 / ((n : ℝ) + 1)), hv_mem n⟩
  have hu : Tendsto u atTop (𝓝 x) := by
    rw [tendsto_subtype_rng, hx]
    exact Tendsto.prodMk_nhds tendsto_const_nhds
      (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ))
  have hv : Tendsto v atTop (𝓝 y) := by
    rw [tendsto_subtype_rng, hy]
    exact Tendsto.prodMk_nhds tendsto_const_nhds
      (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ))
  have hkey : ∀ n : ℕ, u n ∈ F → v n ∈ F := by
    intro n hn
    have hT := seg_preconnected_sub S n.succPNat (hseg n.succPNat)
    have hun : ((u n : S) : ℝ × ℝ) ∈ seg n.succPNat :=
      mem_seg.2 ⟨⟨le_refl _, zero_le_one⟩, by rw [succPNat_cast]⟩
    have hsub := hT.subset_isClopen hF ⟨u n, hun, hn⟩
    have hvn : ((v n : S) : ℝ × ℝ) ∈ seg n.succPNat :=
      mem_seg.2 ⟨⟨zero_le_one, le_refl _⟩, by rw [succPNat_cast]⟩
    exact hsub hvn
  have hev : ∀ᶠ n in atTop, u n ∈ F := hu.eventually (hF.2.mem_nhds hxF)
  exact hF.1.mem_of_tendsto hv (hev.mono fun n hn => hkey n hn)

/-! ### The space `example624Set` -/

private lemma hseg_X : ∀ i : ℕ+, seg i ⊆ example624Set := by
  intro i
  unfold example624Set
  exact (subset_iUnion (fun j : ℕ+ => seg j) i).trans subset_union_left

private lemma hcov_X : ∀ r ∈ example624Set,
    r.1 ∈ Icc (0 : ℝ) 1 ∧ (r.2 = 0 ∨ ∃ j : ℕ+, r.2 = 1 / (j : ℝ)) := by
  intro r hr
  unfold example624Set at hr
  rcases hr with hr | hr
  · obtain ⟨j, hm1, hm2⟩ := mem_iUnion.1 hr
    exact ⟨hm1, Or.inr ⟨j, hm2⟩⟩
  · rcases hr with rfl | rfl
    · exact ⟨⟨le_refl _, zero_le_one⟩, Or.inl rfl⟩
    · exact ⟨⟨zero_le_one, le_refl _⟩, Or.inl rfl⟩

private lemma bottom_X : ∀ r ∈ example624Set, r.2 = 0 →
    r = ((0 : ℝ), (0 : ℝ)) ∨ r = ((1 : ℝ), (0 : ℝ)) := by
  intro r hr h0
  unfold example624Set at hr
  rcases hr with hr | hr
  · exfalso
    obtain ⟨j, _, hm2⟩ := mem_iUnion.1 hr
    have h3 : r.2 = 1 / (j : ℝ) := hm2
    linarith [one_div_pos_nat j]
  · rcases hr with rfl | rfl
    · exact Or.inl rfl
    · exact Or.inr rfl

private lemma hmid_X : ∀ r ∈ example624Set, r.2 = 0 → r.1 ≠ 1 / 2 := by
  intro r hr h0 h1
  rcases bottom_X r hr h0 with h | h <;> rw [h] at h1 <;> norm_num at h1

/-- Engelking 6.1.24. For each `i : ℕ+`, every point of the segment `[0,1] × {1/i}` that lies in the
space `example624Set` has as its component the whole of that segment, viewed inside the subspace. -/
theorem connectedComponent_example624_segment (i : ℕ+) (p : ↥example624Set)
    (hp : (p : ℝ × ℝ) ∈ Icc (0 : ℝ) 1 ×ˢ {1 / (i : ℝ)}) :
    connectedComponent p = Subtype.val ⁻¹' (Icc (0 : ℝ) 1 ×ˢ {1 / (i : ℝ)}) :=
  seg_component example624Set hcov_X i (hseg_X i) p hp

/-- Engelking 6.1.24. The point `p₀ = (0,0)` of the space `example624Set` is its own component. -/
theorem connectedComponent_example624_p0 (p : ↥example624Set) (hp : (p : ℝ × ℝ) = (0, 0)) :
    connectedComponent p = {p} := by
  apply Subset.antisymm
  · intro q hq
    have h0 : (q : ℝ × ℝ).2 = 0 :=
      snd_zero_of_mem_comp example624Set hcov_X p q (by simp [hp]) hq
    have hsep := sep_of_comp example624Set hcov_X hmid_X p (by simp [hp]) q hq
    have hp1 : (p : ℝ × ℝ).1 < 1 / 2 := by rw [hp]; norm_num
    have hq1 : (q : ℝ × ℝ).1 < 1 / 2 := hsep.2 hp1
    rcases bottom_X q q.property h0 with hq' | hq'
    · rw [mem_singleton_iff]
      exact Subtype.ext (hq'.trans hp.symm)
    · exfalso
      rw [hq'] at hq1
      norm_num at hq1
  · exact singleton_subset_iff.2 mem_connectedComponent

/-- Engelking 6.1.24. The point `p₁ = (1,0)` of the space `example624Set` is its own component. -/
theorem connectedComponent_example624_p1 (p : ↥example624Set) (hp : (p : ℝ × ℝ) = (1, 0)) :
    connectedComponent p = {p} := by
  apply Subset.antisymm
  · intro q hq
    have h0 : (q : ℝ × ℝ).2 = 0 :=
      snd_zero_of_mem_comp example624Set hcov_X p q (by simp [hp]) hq
    have hsep := sep_of_comp example624Set hcov_X hmid_X p (by simp [hp]) q hq
    have hp1 : ¬ (p : ℝ × ℝ).1 < 1 / 2 := by rw [hp]; norm_num
    rcases bottom_X q q.property h0 with hq' | hq'
    · exfalso
      have hq1 : (q : ℝ × ℝ).1 < 1 / 2 := by rw [hq']; norm_num
      exact hp1 (hsep.1 hq1)
    · rw [mem_singleton_iff]
      exact Subtype.ext (hq'.trans hp.symm)
  · exact singleton_subset_iff.2 mem_connectedComponent

private lemma cc_p0_eq (p : ↥example624Set) (hp : (p : ℝ × ℝ) = (0, 0)) :
    connectedComponent p = Subtype.val ⁻¹' {((0 : ℝ), (0 : ℝ))} := by
  rw [connectedComponent_example624_p0 p hp]
  ext q
  simp only [mem_singleton_iff, mem_preimage]
  constructor
  · rintro rfl
    exact hp
  · intro h
    exact Subtype.ext (h.trans hp.symm)

private lemma cc_p1_eq (p : ↥example624Set) (hp : (p : ℝ × ℝ) = (1, 0)) :
    connectedComponent p = Subtype.val ⁻¹' {((1 : ℝ), (0 : ℝ))} := by
  rw [connectedComponent_example624_p1 p hp]
  ext q
  simp only [mem_singleton_iff, mem_preimage]
  constructor
  · rintro rfl
    exact hp
  · intro h
    exact Subtype.ext (h.trans hp.symm)

/-- Engelking 6.1.24. The components of the space `example624Set` are exactly the segments
`[0,1] × {1/i}` (`i : ℕ+`) and the two singletons `{p₀}` and `{p₁}`, each taken inside the subspace. -/
theorem range_connectedComponent_example624 :
    Set.range (fun p : ↥example624Set => connectedComponent p) =
      Set.range (fun i : ℕ+ => Subtype.val ⁻¹' (Icc (0 : ℝ) 1 ×ˢ {1 / (i : ℝ)})) ∪
        {Subtype.val ⁻¹' {((0 : ℝ), (0 : ℝ))}, Subtype.val ⁻¹' {((1 : ℝ), (0 : ℝ))}} := by
  ext C
  simp only [mem_union, mem_range, mem_insert_iff, mem_singleton_iff]
  constructor
  · rintro ⟨p, rfl⟩
    by_cases h0 : (p : ℝ × ℝ).2 = 0
    · rcases bottom_X p p.property h0 with hp | hp
      · exact Or.inr (Or.inl (cc_p0_eq p hp))
      · exact Or.inr (Or.inr (cc_p1_eq p hp))
    · obtain ⟨i, hi⟩ := (hcov_X p p.property).2.resolve_left h0
      exact Or.inl ⟨i, (seg_component example624Set hcov_X i (hseg_X i) p
        (mem_seg.2 ⟨(hcov_X p p.property).1, hi⟩)).symm⟩
  · have hX0 : ((0 : ℝ), (0 : ℝ)) ∈ example624Set := by
      unfold example624Set
      exact Or.inr (mem_insert _ _)
    have hX1 : ((1 : ℝ), (0 : ℝ)) ∈ example624Set := by
      unfold example624Set
      exact Or.inr (mem_insert_of_mem _ (mem_singleton _))
    rintro (⟨i, rfl⟩ | rfl | rfl)
    · have hmem : ((0 : ℝ), 1 / (i : ℝ)) ∈ seg i :=
        mem_seg.2 ⟨⟨le_refl _, zero_le_one⟩, rfl⟩
      let pt : ↥example624Set := ⟨((0 : ℝ), 1 / (i : ℝ)), hseg_X i hmem⟩
      exact ⟨pt, seg_component example624Set hcov_X i (hseg_X i) pt hmem⟩
    · exact ⟨⟨((0 : ℝ), (0 : ℝ)), hX0⟩, cc_p0_eq _ rfl⟩
    · exact ⟨⟨((1 : ℝ), (0 : ℝ)), hX1⟩, cc_p1_eq _ rfl⟩

/-- Engelking 6.1.24. In the space `example624Set`, the quasi-component of the point `p₀ = (0,0)`
is the two-point set `{p₀, p₁}`, where `p₁ = (1,0)`. -/
theorem quasiComponent_example624_p0 (p : ↥example624Set) (hp : (p : ℝ × ℝ) = (0, 0)) :
    quasiComponent p = {q : ↥example624Set | (q : ℝ × ℝ) = (0, 0) ∨ (q : ℝ × ℝ) = (1, 0)} := by
  ext q
  constructor
  · intro hq
    by_cases h0 : (q : ℝ × ℝ).2 = 0
    · exact bottom_X q q.property h0
    · exfalso
      obtain ⟨j, hj⟩ := (hcov_X q q.property).2.resolve_left h0
      have hqj : (q : ℝ × ℝ) ∈ seg j := mem_seg.2 ⟨(hcov_X q q.property).1, hj⟩
      have hpF : p ∈ (Subtype.val ⁻¹' seg j : Set ↥example624Set)ᶜ := by
        intro hp'
        have hp'' : (p : ℝ × ℝ) ∈ seg j := hp'
        have h2 := (mem_seg.1 hp'').2
        rw [hp] at h2
        have h3 : (0 : ℝ) = 1 / (j : ℝ) := h2
        linarith [one_div_pos_nat j]
      have hcontra := mem_quasiComponent.1 hq _ (seg_isClopen example624Set hcov_X j).compl hpF
      exact hcontra hqj
  · intro h
    refine mem_quasiComponent.2 fun F hF hpF => ?_
    rcases h with h | h
    · have hqp : q = p := Subtype.ext (h.trans hp.symm)
      rw [hqp]
      exact hpF
    · exact quasi_bottom example624Set hseg_X p q hp h F hF hpF

/-! ### The replaced space `example624ReplacedSet` -/

/-- Engelking 6.1.24, closing remark: the space obtained by replacing the points `p₀` and `p₁` by the intervals
`[0,1/2) × {0}` and `(1/2,1] × {0}` (the transcription had `[0,1/2]`; corrected against the scan, D4). -/
noncomputable def example624ReplacedSet : Set (ℝ × ℝ) :=
  (Ico (0 : ℝ) (1 / 2) ×ˢ {(0 : ℝ)}) ∪ (Ioc (1 / 2 : ℝ) 1 ×ˢ {(0 : ℝ)}) ∪
    (⋃ i : ℕ+, Icc (0 : ℝ) 1 ×ˢ {1 / (i : ℝ)})

private lemma hseg_R : ∀ i : ℕ+, seg i ⊆ example624ReplacedSet := by
  intro i
  unfold example624ReplacedSet
  exact (subset_iUnion (fun j : ℕ+ => seg j) i).trans subset_union_right

private lemma hcov_R : ∀ r ∈ example624ReplacedSet,
    r.1 ∈ Icc (0 : ℝ) 1 ∧ (r.2 = 0 ∨ ∃ j : ℕ+, r.2 = 1 / (j : ℝ)) := by
  intro r hr
  unfold example624ReplacedSet at hr
  rcases hr with (hr | hr) | hr
  · obtain ⟨⟨h1a, h1b⟩, h2⟩ := hr
    exact ⟨⟨h1a, by linarith⟩, Or.inl h2⟩
  · obtain ⟨⟨h1a, h1b⟩, h2⟩ := hr
    exact ⟨⟨by linarith, h1b⟩, Or.inl h2⟩
  · obtain ⟨j, hm1, hm2⟩ := mem_iUnion.1 hr
    exact ⟨hm1, Or.inr ⟨j, hm2⟩⟩

private lemma hmid_R : ∀ r ∈ example624ReplacedSet, r.2 = 0 → r.1 ≠ 1 / 2 := by
  intro r hr h0 h1
  unfold example624ReplacedSet at hr
  rcases hr with (hr | hr) | hr
  · obtain ⟨⟨_, h1b⟩, _⟩ := hr
    linarith
  · obtain ⟨⟨h1a, _⟩, _⟩ := hr
    linarith
  · obtain ⟨j, _, hm2⟩ := mem_iUnion.1 hr
    have h3 : r.2 = 1 / (j : ℝ) := hm2
    linarith [one_div_pos_nat j]

private lemma replaced_eq :
    example624ReplacedSet =
      {((1 : ℝ) / 2, (0 : ℝ))}ᶜ ∩
        (Icc (0 : ℝ) 1 ×ˢ insert (0 : ℝ) (Set.range (fun n : ℕ => 1 / ((n : ℝ) + 1)))) := by
  ext r
  constructor
  · intro hr
    have hcR := hcov_R r hr
    refine ⟨?_, hcR.1, ?_⟩
    · intro h
      rw [mem_singleton_iff] at h
      exact hmid_R r hr (by rw [h]) (by rw [h])
    · rcases hcR.2 with h0 | ⟨j, hj⟩
      · exact Or.inl h0
      · obtain ⟨n, hn⟩ := exists_nat_of_pnat j
        exact Or.inr ⟨n, by rw [hj, hn]⟩
  · rintro ⟨hU, hr1, hr2⟩
    rcases hr2 with h0 | ⟨n, hn⟩
    · have hne : r.1 ≠ 1 / 2 := by
        intro h1
        apply hU
        rw [mem_singleton_iff]
        exact Prod.ext h1 h0
      rcases lt_or_gt_of_ne hne with hlt | hgt
      · exact Or.inl (Or.inl ⟨⟨hr1.1, hlt⟩, h0⟩)
      · exact Or.inl (Or.inr ⟨⟨hgt, hr1.2⟩, h0⟩)
    · exact Or.inr (mem_iUnion.2 ⟨n.succPNat, mem_seg.2 ⟨hr1, by rw [succPNat_cast]; exact hn.symm⟩⟩)

/-- Engelking 6.1.24, closing remark: the replaced space is locally compact. -/
theorem locallyCompactSpace_example624_replaced :
    LocallyCompactSpace ↥example624ReplacedSet := by
  have hT : IsClosed (insert (0 : ℝ) (Set.range (fun n : ℕ => 1 / ((n : ℝ) + 1)))) :=
    (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).isCompact_insert_range.isClosed
  have hZ : IsClosed (Icc (0 : ℝ) 1 ×ˢ insert (0 : ℝ) (Set.range (fun n : ℕ => 1 / ((n : ℝ) + 1)))) :=
    isClosed_Icc.prod hT
  have hloc : IsLocallyClosed example624ReplacedSet :=
    ⟨_, _, isOpen_compl_singleton, hZ, replaced_eq⟩
  exact hloc.locallyCompactSpace

/-- Engelking 6.1.24, closing remark ("with similar properties"): in the replaced space, too, components and
quasi-components differ. The quasi-component of `(0,0)` contains `(1,0)`, but the component of `(0,0)` does not. -/
theorem example624Replaced_quasiComponent_ne_component (p q : ↥example624ReplacedSet)
    (hp : (p : ℝ × ℝ) = (0, 0)) (hq : (q : ℝ × ℝ) = (1, 0)) :
    q ∈ quasiComponent p ∧ q ∉ connectedComponent p := by
  refine ⟨mem_quasiComponent.2 fun F hF hpF =>
    quasi_bottom example624ReplacedSet hseg_R p q hp hq F hF hpF, fun hmem => ?_⟩
  have hsep := sep_of_comp example624ReplacedSet hcov_R hmid_R p (by simp [hp]) q hmem
  rw [hp, hq] at hsep
  norm_num at hsep

end Engelking
