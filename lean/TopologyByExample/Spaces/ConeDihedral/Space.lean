/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConeIntegers
public import TopologyByExample.Spaces.ConeDihedral.Group
public import Mathlib.Topology.Separation.Basic
public import Mathlib.Topology.Bases
public import Mathlib.Order.Filter.Ultrafilter.Basic
public import Mathlib.Order.Filter.Cofinite
public import Mathlib.Topology.Homeomorph.Defs

/-!
# The cone-dihedral space `ℤ × D∞`

The topology on `Pt = ℤ × D∞` has as a subbase of closed sets the *pieces*
`L × {h}` and the *gadgets* `{(l + a.z, h * a.d) : l ∈ L, a ∈ A k}`, for `L` compact in the cone
topology (`ConeIntegers.IsConeCompact`), `h ∈ D∞` and `k ∈ ℕ`. Left translations are homeomorphisms.

We prove the space is compact (an ultrafilter argument on the subbase), `T₁`, and that the set
`K = {(-2 ^ n, 1) : n ∈ ℕ}` meets every subbasic closed set in a finite set. Hence `K` is compact
and a nonprincipal ultrafilter on `K` converges to every point; so the space is not Hausdorff and
not discrete.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.ConeDihedral

open TopologyByExample.ConeIntegers

/-! ### The subbase -/

/-- The piece `L × {h}`. -/
def piece (L : Set ℤ) (h : DihedralGroup 0) : Set Pt := {x | x.z ∈ L ∧ x.d = h}

/-- The gadget `{(l + a.z, h * a.d) : l ∈ L, a ∈ A k}`. -/
def gadget (L : Set ℤ) (h : DihedralGroup 0) (k : ℕ) : Set Pt :=
  {x | ∃ a ∈ A k, x.z - a.z ∈ L ∧ x.d = h * a.d}

/-- The subbasic closed sets: pieces and gadgets over cone-compact sets. -/
def IsSub (S : Set Pt) : Prop :=
  (∃ L h, IsConeCompact L ∧ S = piece L h) ∨ ∃ L h k, IsConeCompact L ∧ S = gadget L h k

instance : TopologicalSpace Pt := TopologicalSpace.generateFrom {U | IsSub Uᶜ}

theorem IsSub.isClosed {S : Set Pt} (hS : IsSub S) : IsClosed S :=
  ⟨TopologicalSpace.isOpen_generateFrom_of_mem (by simpa using hS)⟩

theorem isSub_piece {L : Set ℤ} (hL : IsConeCompact L) (h : DihedralGroup 0) : IsSub (piece L h) :=
  Or.inl ⟨L, h, hL, rfl⟩

theorem isSub_gadget {L : Set ℤ} (hL : IsConeCompact L) (h : DihedralGroup 0) (k : ℕ) :
    IsSub (gadget L h k) :=
  Or.inr ⟨L, h, k, hL, rfl⟩

theorem gadget_mono {L L' : Set ℤ} (hL : L ⊆ L') (h : DihedralGroup 0) {k k' : ℕ}
    (hk : k' ≤ k) : gadget L h k ⊆ gadget L' h k' := by
  rintro x ⟨a, ha, hx, hxd⟩
  exact ⟨a, A_antitone hk ha, hL hx, hxd⟩

/-- A closed set and a point outside it are separated by a finite union of subbasic sets. -/
theorem exists_finset_isSub {C : Set Pt} (hC : IsClosed C) {y : Pt} (hy : y ∉ C) :
    ∃ I : Finset (Set Pt), (∀ S ∈ I, IsSub S) ∧ C ⊆ ⋃₀ (I : Set (Set Pt)) ∧
      y ∉ ⋃₀ (I : Set (Set Pt)) := by
  classical
  have hb := TopologicalSpace.isTopologicalBasis_of_subbasis (s := {U : Set Pt | IsSub Uᶜ}) rfl
  obtain ⟨b, ⟨f, ⟨hf, hfs⟩, rfl⟩, hyb, hbC⟩ := hb.mem_nhds_iff.1 (hC.isOpen_compl.mem_nhds hy)
  refine ⟨(hf.image compl).toFinset, ?_, ?_, ?_⟩
  · intro S hS
    obtain ⟨U, hU, rfl⟩ := (Set.Finite.mem_toFinset _).1 hS
    exact hfs hU
  · intro x hx
    have hx' : x ∉ ⋂₀ f := fun h ↦ hbC h hx
    rw [mem_sInter] at hx'
    push Not at hx'
    obtain ⟨U, hU, hxU⟩ := hx'
    exact ⟨Uᶜ, (Set.Finite.mem_toFinset _).2 ⟨U, hU, rfl⟩, hxU⟩
  · rintro ⟨S, hS, hyS⟩
    obtain ⟨U, hU, rfl⟩ := (Set.Finite.mem_toFinset _).1 hS
    exact hyS (hyb U hU)

/-- An irreducible closed set and a point outside it are separated by one subbasic set. -/
theorem exists_isSub_of_isIrreducible {C : Set Pt} (hC : IsClosed C) (hirr : IsIrreducible C)
    {y : Pt} (hy : y ∉ C) : ∃ S, IsSub S ∧ C ⊆ S ∧ y ∉ S := by
  obtain ⟨I, hI, hCI, hyI⟩ := exists_finset_isSub hC hy
  obtain ⟨S, hS, hCS⟩ := isIrreducible_iff_sUnion_isClosed.1 hirr I
    (fun S hS ↦ (hI S hS).isClosed) hCI
  exact ⟨S, hI S hS, hCS, fun h ↦ hyI ⟨S, hS, h⟩⟩

/-! ### Translations -/

theorem preimage_mul_piece (g : Pt) (L : Set ℤ) (h : DihedralGroup 0) :
    (g * ·) ⁻¹' piece L h = piece {l | g.z + l ∈ L} (g.d⁻¹ * h) := by
  ext x
  simp only [piece, mem_preimage, mem_ofPred_eq, Pt.mul_z, Pt.mul_d]
  rw [eq_inv_mul_iff_mul_eq]

theorem preimage_mul_gadget (g : Pt) (L : Set ℤ) (h : DihedralGroup 0) (k : ℕ) :
    (g * ·) ⁻¹' gadget L h k = gadget {l | g.z + l ∈ L} (g.d⁻¹ * h) k := by
  ext x
  simp only [gadget, mem_preimage, mem_ofPred_eq, Pt.mul_z, Pt.mul_d, mul_assoc]
  refine exists_congr fun a ↦ and_congr_right fun _ ↦ ?_
  rw [eq_inv_mul_iff_mul_eq, add_sub_assoc]

theorem IsSub.preimage_mul {S : Set Pt} (hS : IsSub S) (g : Pt) : IsSub ((g * ·) ⁻¹' S) := by
  rcases hS with ⟨L, h, hL, rfl⟩ | ⟨L, h, k, hL, rfl⟩
  · rw [preimage_mul_piece]
    exact isSub_piece (hL.preimage_add _) _
  · rw [preimage_mul_gadget]
    exact isSub_gadget (hL.preimage_add _) _ _

theorem continuous_mul_left' (g : Pt) : Continuous (g * ·) := by
  refine continuous_generateFrom_iff.2 fun U hU ↦ ?_
  have := (IsSub.preimage_mul (S := Uᶜ) hU g).isClosed
  rw [preimage_compl] at this
  exact isClosed_compl_iff.1 this

/-- Left translation by `g` as a homeomorphism. -/
def mulLeftHomeo (g : Pt) : Pt ≃ₜ Pt where
  toFun := (g * ·)
  invFun := (g⁻¹ * ·)
  left_inv x := inv_mul_cancel_left g x
  right_inv x := mul_inv_cancel_left g x
  continuous_toFun := continuous_mul_left' g
  continuous_invFun := continuous_mul_left' g⁻¹

@[simp] theorem mulLeftHomeo_apply (g x : Pt) : mulLeftHomeo g x = g * x := rfl

/-! ### Traces on cosets -/

/-- The trace of a set on the coset `ℤ × {h₀}`. -/
def trace (S : Set Pt) (h₀ : DihedralGroup 0) : Set ℤ := {l | (⟨l, h₀⟩ : Pt) ∈ S}

theorem trace_gadget (L : Set ℤ) (h h₀ : DihedralGroup 0) (k : ℕ) :
    trace (gadget L h k) h₀ = ⋃ a ∈ {a ∈ A 0 | a.d = h⁻¹ * h₀} ∩ A k, {l | l - a.z ∈ L} := by
  ext l
  simp only [trace, gadget, mem_ofPred_eq, mem_iUnion, mem_inter_iff, exists_prop]
  refine exists_congr fun a ↦ ⟨fun ⟨ha, hl, hd⟩ ↦ ⟨⟨⟨A_antitone (Nat.zero_le k) ha, ?_⟩, ha⟩, hl⟩,
    fun ⟨⟨⟨_, hd⟩, ha⟩, hl⟩ ↦ ⟨ha, hl, ?_⟩⟩
  · rw [hd, inv_mul_cancel_left]
  · rw [hd, mul_inv_cancel_left]

/-- Traces of subbasic sets on cosets are cone-compact. -/
theorem IsSub.small_trace {S : Set Pt} (hS : IsSub S) (h₀ : DihedralGroup 0) :
    IsConeCompact (trace S h₀) := by
  classical
  rcases hS with ⟨L, h, hL, rfl⟩ | ⟨L, h, k, hL, rfl⟩
  · by_cases hh : h₀ = h
    · subst hh
      convert hL using 1
      ext l
      simp [trace, piece]
    · convert isConeCompact_empty using 1
      ext l
      simp [trace, piece, hh]
  · rw [trace_gadget]
    exact isConeCompact_biUnion ((finite_fibre _).subset inter_subset_left) fun a _ ↦ hL.translate _

theorem inter_coset_subset_piece (S : Set Pt) (h₀ : DihedralGroup 0) :
    S ∩ {x | x.d = h₀} ⊆ piece (trace S h₀) h₀ := by
  rintro ⟨l, d⟩ ⟨hx, rfl⟩
  exact ⟨hx, rfl⟩

/-! ### Basic separation -/

instance : T1Space Pt := by
  refine ⟨fun x ↦ ?_⟩
  convert (isSub_piece (isConeCompact_singleton x.z) x.d).isClosed using 1
  ext y
  simp [piece, Pt.ext_iff]

/-- The criterion for convergence of a filter in a topology generated by a subbase. -/
theorem le_nhds_iff {f : Filter Pt} {x : Pt} : f ≤ 𝓝 x ↔ ∀ S, IsSub S → x ∉ S → Sᶜ ∈ f := by
  have := TopologicalSpace.tendsto_nhds_generateFrom_iff (m := id) (f := f)
    (g := {U : Set Pt | IsSub Uᶜ}) (b := x)
  refine this.trans ⟨fun h S hS hx ↦ h Sᶜ (by simpa using hS) hx, fun h U hU hx ↦ ?_⟩
  simpa using h Uᶜ hU (by simpa using hx)

theorem ultrafilter_le_nhds_iff {𝒰 : Ultrafilter Pt} {x : Pt} :
    ↑𝒰 ≤ 𝓝 x ↔ ∀ S, IsSub S → S ∈ 𝒰 → x ∈ S := by
  rw [le_nhds_iff]
  refine forall_congr' fun S ↦ forall_congr' fun _ ↦ ?_
  rw [Ultrafilter.mem_coe, Ultrafilter.compl_mem_iff_notMem]
  tauto

/-! ### Compactness -/

theorem gadget_inter_gadget_subset {L L' : Set ℤ} {h h' : DihedralGroup 0} (k k' : ℕ) :
    gadget L h k ∩ gadget L' h' k' ⊆
      ⋃ y ∈ (fun a : Pt ↦ h * a.d) '' {a ∈ A 0 | ∃ a' ∈ A 0, a.d = (h⁻¹ * h') * a'.d},
        {x : Pt | x.d = y} := by
  rintro x ⟨⟨a, ha, -, hxa⟩, ⟨a', ha', -, hxa'⟩⟩
  refine mem_iUnion₂.2 ⟨h * a.d, ⟨a, ⟨A_antitone (Nat.zero_le _) ha,
    a', A_antitone (Nat.zero_le _) ha', ?_⟩, rfl⟩, hxa⟩
  rw [mul_assoc, ← hxa', hxa, inv_mul_cancel_left]

theorem finite_gadget_inter_index {h h' : DihedralGroup 0} (hh : h ≠ h') :
    ((fun a : Pt ↦ h * a.d) '' {a ∈ A 0 | ∃ a' ∈ A 0, a.d = (h⁻¹ * h') * a'.d}).Finite := by
  refine (finite_shift ?_).image _
  intro e
  apply hh
  rw [← mul_inv_cancel_left h h', e, mul_one]

theorem iInter_gadget_subset {ι : Type*} (u : Finset ι) (L : ι → Set ℤ) (k : ι → ℕ)
    (L₀ : Set ℤ) (h₀ : DihedralGroup 0) (k₀ : ℕ) :
    gadget L₀ h₀ k₀ ∩ (⋂ i ∈ u, gadget (L i) h₀ (k i)) ⊆
      {x | x.d = h₀} ∪ gadget (L₀ ∩ ⋂ i ∈ u, L i) h₀ 0 := by
  rintro x ⟨⟨a, ha, hxa, hxd⟩, hx⟩
  by_cases hd : x.d = h₀
  · exact Or.inl hd
  refine Or.inr ⟨a, A_antitone (Nat.zero_le _) ha, ⟨hxa, mem_iInter₂.2 fun i hi ↦ ?_⟩, hxd⟩
  obtain ⟨a', ha', hxa', hxd'⟩ := mem_iInter₂.1 hx i hi
  have had : a.d ≠ 1 := fun e ↦ hd (by rw [hxd, e, mul_one])
  have : a' = a := eq_of_d_eq (A_antitone (Nat.zero_le _) ha') (A_antitone (Nat.zero_le _) ha)
    (mul_left_cancel (hxd'.symm.trans hxd)) (by
      rw [mul_left_cancel (hxd'.symm.trans hxd)]
      exact had)
  rw [← this]
  exact hxa'

theorem piece_subset_coset (L : Set ℤ) (h : DihedralGroup 0) : piece L h ⊆ {x | x.d = h} :=
  fun _ hx ↦ hx.2

/-- Every ultrafilter has a point lying in all of its subbasic members. -/
theorem exists_mem_all (𝒰 : Ultrafilter Pt) : ∃ x : Pt, ∀ S, IsSub S → S ∈ 𝒰 → x ∈ S := by
  classical
  by_cases hne : ∃ S, IsSub S ∧ S ∈ 𝒰
  swap
  · exact ⟨1, fun S hS hSU ↦ absurd ⟨S, hS, hSU⟩ hne⟩
  obtain ⟨S₀, hS₀, hS₀U⟩ := hne
  by_cases hA : ∃ h₀, {x : Pt | x.d = h₀} ∈ 𝒰
  · -- Some coset is in the ultrafilter: use the traces on it.
    obtain ⟨h₀, hc⟩ := hA
    let ι := {S : Set Pt // IsSub S ∧ S ∈ 𝒰}
    obtain ⟨l, -, hl⟩ := isConeCompact_inter_iInter_nonempty (hS₀.small_trace h₀)
      (fun i : ι ↦ trace i.val h₀) (fun i ↦ i.property.1.small_trace h₀) fun u ↦ by
        have hm : S₀ ∩ (⋂ i ∈ u, i.val) ∩ {x : Pt | x.d = h₀} ∈ 𝒰 :=
          inter_mem (inter_mem hS₀U ((biInter_finset_mem u).2 fun i _ ↦ i.property.2)) hc
        obtain ⟨⟨l, d⟩, ⟨hx₀, hxi⟩, hxd⟩ := Ultrafilter.nonempty_of_mem hm
        change d = h₀ at hxd
        subst hxd
        exact ⟨l, hx₀, mem_iInter₂.2 fun i hi ↦ mem_iInter₂.1 hxi i hi⟩
    exact ⟨⟨l, h₀⟩, fun S hS hSU ↦ mem_iInter.1 hl ⟨S, hS, hSU⟩⟩
  · -- No coset is in the ultrafilter: all members are gadgets over one coset.
    push Not at hA
    have hgad : ∀ S, IsSub S → S ∈ 𝒰 → ∃ L h k, IsConeCompact L ∧ S = gadget L h k := by
      intro S hS hSU
      rcases hS with ⟨L, h, -, rfl⟩ | hg
      · exact absurd (mem_of_superset hSU (piece_subset_coset L h)) (hA h)
      · exact hg
    obtain ⟨L₀, h₀, k₀, hL₀, rfl⟩ := hgad S₀ hS₀ hS₀U
    have hsame : ∀ L h k, gadget L h k ∈ 𝒰 → h = h₀ := by
      intro L h k hU
      by_contra hh
      have hm := mem_of_superset (inter_mem hU hS₀U) (gadget_inter_gadget_subset k k₀)
      obtain ⟨y, -, hy⟩ := (Ultrafilter.finite_biUnion_mem_iff
        (finite_gadget_inter_index hh)).1 hm
      exact hA y hy
    let ι := {L : Set ℤ // IsConeCompact L ∧ ∃ k, gadget L h₀ k ∈ 𝒰}
    obtain ⟨l, -, hl⟩ := isConeCompact_inter_iInter_nonempty hL₀ (fun i : ι ↦ i.val)
      (fun i ↦ i.property.1) fun u ↦ by
        let k : ι → ℕ := fun i ↦ i.property.2.choose
        have hm : gadget L₀ h₀ k₀ ∩ (⋂ i ∈ u, gadget i.val h₀ (k i)) ∈ 𝒰 :=
          inter_mem hS₀U ((biInter_finset_mem u).2 fun i _ ↦ i.property.2.choose_spec)
        have hm' := mem_of_superset hm (iInter_gadget_subset u (fun i : ι ↦ i.val) k L₀ h₀ k₀)
        rcases Ultrafilter.union_mem_iff.1 hm' with hc | hg
        · exact absurd hc (hA h₀)
        · obtain ⟨x, a, -, hxa, -⟩ := Ultrafilter.nonempty_of_mem hg
          exact ⟨_, hxa⟩
    refine ⟨⟨l, h₀⟩, fun S hS hSU ↦ ?_⟩
    obtain ⟨L, h, k, hL, rfl⟩ := hgad S hS hSU
    obtain rfl := hsame L h k hSU
    refine ⟨1, one_mem_A k, ?_, by simp⟩
    simpa using mem_iInter.1 hl ⟨L, hL, k, hSU⟩

instance : CompactSpace Pt := by
  refine ⟨isCompact_iff_ultrafilter_le_nhds.2 fun 𝒰 _ ↦ ?_⟩
  obtain ⟨x, hx⟩ := exists_mem_all 𝒰
  exact ⟨x, mem_univ x, ultrafilter_le_nhds_iff.2 hx⟩

/-! ### The compact set `K` -/

/-- The points `(-2 ^ n, 1)`. -/
def kpt (n : ℕ) : Pt := ⟨-(2 : ℤ) ^ n, 1⟩

/-- The set `K = {(-2 ^ n, 1) : n ∈ ℕ}`. -/
def K : Set Pt := range kpt

theorem kpt_injective : Function.Injective kpt := by
  intro m n h
  have h' := congrArg Pt.z h
  simp only [kpt, neg_inj] at h'
  exact Nat.pow_right_injective le_rfl (by exact_mod_cast h')

theorem K_infinite : K.Infinite := infinite_range_of_injective kpt_injective

theorem one_notMem_K : (1 : Pt) ∉ K := by
  rintro ⟨n, hn⟩
  have h := congrArg Pt.z hn
  simp only [kpt, Pt.one_z, neg_eq_zero] at h
  exact pow_ne_zero n two_ne_zero h

/-- Every subbasic set meets `K` in a finite set. -/
theorem IsSub.finite_inter_K {S : Set Pt} (hS : IsSub S) : (S ∩ K).Finite := by
  obtain ⟨b, hb⟩ := (hS.small_trace 1).exists_le
  refine ((Set.finite_Iio (-b).toNat).image kpt).subset ?_
  rintro x ⟨hxS, n, rfl⟩
  refine ⟨n, ?_, rfl⟩
  have h1 := hb _ hxS
  have h2 : ((n : ℕ) : ℤ) < 2 ^ n := by exact_mod_cast Nat.lt_two_pow_self
  change n < (-b).toNat
  omega

/-- An ultrafilter containing `K` and no singleton converges to every point. -/
theorem le_nhds_of_K_mem {𝒰 : Ultrafilter Pt} (hK : K ∈ 𝒰) (hs : ∀ x : Pt, ({x} : Set Pt) ∉ 𝒰)
    (y : Pt) : ↑𝒰 ≤ 𝓝 y := by
  refine ultrafilter_le_nhds_iff.2 fun S hS hSU ↦ ?_
  obtain ⟨x, -, hx⟩ := Ultrafilter.eq_pure_of_finite_mem hS.finite_inter_K (inter_mem hSU hK)
  exact absurd (hx ▸ Ultrafilter.mem_pure.2 rfl : ({x} : Set Pt) ∈ 𝒰) (hs x)

theorem isCompact_K : IsCompact K := by
  refine isCompact_iff_ultrafilter_le_nhds.2 fun 𝒰 hU ↦ ?_
  have hK : K ∈ 𝒰 := le_principal_iff.1 hU
  by_cases hs : ∃ x : Pt, ({x} : Set Pt) ∈ 𝒰
  · obtain ⟨x, hx⟩ := hs
    obtain ⟨y, rfl, hy⟩ := Ultrafilter.eq_pure_of_finite_mem (Set.finite_singleton x) hx
    subst hy
    exact ⟨y, Ultrafilter.mem_pure.1 hK, by rw [Ultrafilter.coe_pure]; exact pure_le_nhds y⟩
  · push Not at hs
    exact ⟨kpt 0, mem_range_self 0, le_nhds_of_K_mem hK hs _⟩

/-- A nonprincipal ultrafilter on `K`. -/
theorem exists_ultrafilter_K : ∃ 𝒰 : Ultrafilter Pt, K ∈ 𝒰 ∧ ∀ x : Pt, ({x} : Set Pt) ∉ 𝒰 := by
  have : (cofinite ⊓ 𝓟 K).NeBot := cofinite_inf_principal_neBot_iff.2 K_infinite
  refine ⟨Ultrafilter.of (cofinite ⊓ 𝓟 K), ?_, fun x hx ↦ ?_⟩
  · exact Ultrafilter.of_le _ (mem_inf_of_right (mem_principal_self K))
  · have h : ({x}ᶜ : Set Pt) ∈ Ultrafilter.of (cofinite ⊓ 𝓟 K) :=
      Ultrafilter.of_le _ (mem_inf_of_left (Set.finite_singleton x).compl_mem_cofinite)
    exact (Ultrafilter.compl_mem_iff_notMem.1 h) hx

theorem not_t2Space : ¬T2Space Pt := by
  intro _
  obtain ⟨𝒰, hK, hs⟩ := exists_ultrafilter_K
  have h := tendsto_nhds_unique (f := id) (l := (𝒰 : Filter Pt)) (a := (1 : Pt)) (b := ct)
    (le_nhds_of_K_mem hK hs _) (le_nhds_of_K_mem hK hs _)
  have := congrArg Pt.z h
  simp [ct] at this

theorem not_discreteTopology : ¬DiscreteTopology Pt := by
  intro _
  obtain ⟨𝒰, hK, hs⟩ := exists_ultrafilter_K
  have h := le_nhds_of_K_mem hK hs 1
  rw [nhds_discrete] at h
  exact hs 1 (h (mem_pure.2 rfl))

end TopologyByExample.ConeDihedral
