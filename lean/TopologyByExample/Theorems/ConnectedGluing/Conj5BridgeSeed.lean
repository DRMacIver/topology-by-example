/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.CompleteBiconnectedPart07
public import TopologyByExample.Theorems.PolishSpacesZeroDimChar

/-!
# The split Cantor reflection of the thin seed

Adjoining the closed left cuts at the boundary ports gives the topology
through which the binary colorings of the thin seed factor. This refinement
of Cantor space is Polish and nowhere locally compact.

This file was written by Codex (OpenAI's AI model) working under the direction of
Lucas Wiman. The split reflection interface was exposed by Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Conj5Bridge

open Conj5ThinSeed

namespace Split

/-- The strip data of the thin seed. -/
abbrev d : StripData := actualStripData
/-- Boundary coordinates. -/
abbrev b (k : ℕ) : Horizontal := d.coordinate (0, k)
/-- The split Cantor reflection is realized as a graph in this product. -/
abbrev Carrier := Horizontal × (ℕ → Bool)

/-- Membership in each closed left interval. -/
def cuts (c : Horizontal) (k : ℕ) : Bool := decide (c ≤ b k)
/-- The cut pattern approached from the right. -/
def rightCuts (c : Horizontal) (k : ℕ) : Bool := decide (c < b k)
/-- Graph of the boundary cut pattern. -/
def carrier : Set Carrier := {p | p.2 = cuts p.1}
/-- The split Cantor reflection of the thin seed. -/
abbrev Reflection := ↥carrier

/-- A coordinate together with its cut pattern. -/
def lift (c : Horizontal) : Reflection := ⟨(c, cuts c), rfl⟩
/-- Record the horizontal coordinate and its cut pattern. -/
def reflect (x : d.Space) : Reflection := lift (d.projection x)

theorem isGδ_carrier : IsGδ carrier := by
  let A (k : ℕ) : Set Carrier := {p | p.2 k = true}
  let L (k : ℕ) : Set Carrier := Prod.fst ⁻¹' Iic (b k)
  have hA (k : ℕ) : IsClopen (A k) :=
    (isClopen_discrete {true}).preimage ((continuous_apply k).comp continuous_snd)
  have hL (k : ℕ) : IsClosed (L k) := isClosed_Iic.preimage continuous_fst
  have he : carrier = ⋂ k, (A k ∩ L k) ∪ ((A k)ᶜ ∩ (L k)ᶜ) := by
    ext p
    rw [mem_iInter]
    simp only [carrier, mem_ofPred_eq, funext_iff, A, L, cuts, mem_union, mem_inter_iff,
      mem_compl_iff, mem_preimage, mem_Iic]
    refine forall_congr' fun k ↦ ?_
    by_cases h : p.1 ≤ b k <;> cases p.2 k <;> simp [h]
  rw [he]
  exact IsGδ.iInter fun k ↦ ((hA k).isClosed.inter (hL k)).isGδ.union
    (((hA k).isOpen.isClosed_compl).isGδ.inter (hL k).isOpen_compl.isGδ)

instance : PolishSpace Reflection := by
  have : PolishSpace Horizontal := isClosed_cantorSet.polishSpace
  have : PolishSpace (ℕ → Bool) := {}
  exact isGδ_carrier.polishSpace

instance : ZeroDimensionalSpace Reflection := by
  have : ZeroDimensionalSpace Horizontal :=
    (Homeomorph.zeroDimensionalSpace_iff cantorSetHomeomorphNatToBool).mpr inferInstance
  exact zeroDimensionalSpace_of_isInducing IsInducing.subtypeVal

theorem reflect_surjective : Function.Surjective reflect := by
  rintro ⟨⟨c, z⟩, hz⟩
  obtain ⟨x, hx⟩ := d.projection_surjective c
  exact ⟨x, Subtype.ext (Prod.ext (by exact hx) (by
    change cuts (d.projection x) = z
    rw [hx]
    exact hz.symm))⟩

theorem thin_lower (x : d.Space) : d.lower 0 (d.projection x) ≤ x.val.2 := by
  rcases x.property with ⟨k, hk⟩ | hx
  · change d.port (0, k) = x.val at hk
    change d.lower 0 x.val.1 ≤ x.val.2
    rw [← hk]
    exact (d.lower_lt_midpoint (0, k)).le
  · exact (d.lower_le_upper 0 (d.projection x)).trans hx.1.2.le

theorem isClopen_seed_cut (k : ℕ) :
    IsClopen (d.projection ⁻¹' Iic (b k)) := by
  refine ⟨isClosed_Iic.preimage d.continuous_projection, ?_⟩
  apply isOpen_iff_mem_nhds.mpr
  intro x hx
  change d.projection x ≤ b k at hx
  rcases hx.lt_or_eq with hlt | he
  · exact Filter.mem_of_superset
      ((isOpen_Iio.preimage d.continuous_projection).mem_nhds hlt) fun _ h ↦ h.le
  have he' : x = d.boundaryPort k := (d.projection_eq_iff x k).mp he
  subst x
  obtain ⟨t, hmt, htu⟩ := exists_between (d.midpoint_lt_upper (0, k))
  have hb : ∀ᶠ a in 𝓝[Ioi (b k)] (b k), t < d.lower 0 a :=
    (d.right_limit (0, k)).fst_nhds.eventually (Ioi_mem_nhds htu)
  obtain ⟨U, hU, hcut⟩ := mem_nhdsWithin_iff_exists_mem_nhds_inter.mp hb
  have hUn : d.projection ⁻¹' U ∈ 𝓝 (d.boundaryPort k) :=
    d.continuous_projection.continuousAt.preimage_mem_nhds hU
  have htn : (fun y : d.Space ↦ y.val.2) ⁻¹' Iio t ∈ 𝓝 (d.boundaryPort k) :=
    (isOpen_Iio.preimage (continuous_snd.comp continuous_subtypeVal)).mem_nhds hmt
  refine Filter.mem_of_superset (inter_mem hUn htn) fun y hy ↦ ?_
  apply le_of_not_gt
  intro hygt
  exact (not_lt_of_ge ((thin_lower y).trans hy.2.le)) (hcut ⟨hy.1, hygt⟩)

theorem continuous_reflect : Continuous reflect := by
  refine (d.continuous_projection.prodMk ?_).subtype_mk _
  apply continuous_pi
  intro k
  rw [continuous_bool_rng true]
  have he : (fun x : d.Space ↦ cuts (d.projection x) k) ⁻¹' {true} =
      d.projection ⁻¹' Iic (b k) := by
    ext x
    simp [cuts]
  rw [he]
  exact isClopen_seed_cut k

theorem open_window {W : Set Carrier} (hW : IsOpen W) {c : Horizontal}
    (hc : (c, cuts c) ∈ W) :
    ∃ H : Set Horizontal, IsOpen H ∧ H.Nonempty ∧
      ∀ a ∈ H, (a, cuts a) ∈ W := by
  classical
  obtain ⟨U, V, hU, hV, hcU, hcV, hUV⟩ := isOpen_prod_iff.mp hW c (cuts c) hc
  obtain ⟨I, s, hs, hIs⟩ := isOpen_pi_iff.mp hV (cuts c) hcV
  let test (i : ℕ) : Set Horizontal := if c ≤ b i then Iio (b i) else Ioi (b i)
  have htest (i : ℕ) : IsOpen (test i) := by
    by_cases hi : c ≤ b i <;> simp [test, hi, isOpen_Iio, isOpen_Ioi]
  have hmem {i : ℕ} (hi : c ≠ b i) : c ∈ test i := by
    by_cases h : c ≤ b i
    · simpa [test, h] using h.lt_of_ne hi
    · simpa [test, h] using lt_of_not_ge h
  have hne : (U ∩ ⋂ i ∈ I, test i).Nonempty := by
    by_cases hj : ∃ j, c = b j
    · obtain ⟨j, rfl⟩ := hj
      let Q := U ∩ ⋂ i ∈ I.erase j, test i
      have hQ : IsOpen Q := hU.inter ((I.erase j).finite_toSet.isOpen_biInter fun i _ ↦ htest i)
      have hjQ : b j ∈ Q := by
        refine ⟨hcU, mem_iInter₂.mpr fun i hi ↦ hmem ?_⟩
        exact fun h ↦ (Finset.mem_erase.mp hi).1
          (congrArg Prod.snd (d.coordinate_injective h)).symm
      obtain ⟨a, haQ, ha⟩ := mem_closure_iff.mp (d.left_accumulation (0, j)) Q hQ hjQ
      refine ⟨a, haQ.1, mem_iInter₂.mpr fun i hi ↦ ?_⟩
      by_cases hij : i = j
      · subst i
        simpa [test] using ha
      · exact mem_iInter₂.mp haQ.2 i (Finset.mem_erase.mpr ⟨hij, hi⟩)
    · exact ⟨c, hcU, mem_iInter₂.mpr fun i _ ↦ hmem (fun hi ↦ hj ⟨i, hi⟩)⟩
  refine ⟨U ∩ ⋂ i ∈ I, test i,
    hU.inter (I.finite_toSet.isOpen_biInter fun i _ ↦ htest i), hne, ?_⟩
  intro a ha
  have hcut (i : ℕ) (hi : i ∈ I) : cuts a i = cuts c i := by
    have hm := mem_iInter₂.mp ha.2 i hi
    by_cases h : c ≤ b i
    · have hlt : a < b i := by simpa [test, h] using hm
      simp [cuts, h, hlt.le]
    · have hlt : b i < a := by simpa [test, h] using hm
      simp [cuts, h, not_le_of_gt hlt]
  refine hUV ⟨ha.1, hIs fun i hi ↦ ?_⟩
  change cuts a i ∈ s i
  rw [hcut i hi]
  exact (hs i hi).2

theorem dense_ports : Dense (range (fun k ↦ lift (b k))) := by
  refine dense_iff_inter_open.mpr fun V hV hne ↦ ?_
  obtain ⟨W, hW, rfl⟩ := isOpen_induced_iff.mp hV
  obtain ⟨⟨⟨c, z⟩, hz⟩, hc⟩ := hne
  change z = cuts c at hz
  subst z
  obtain ⟨H, hH, hHne, hHW⟩ := open_window hW hc
  obtain ⟨k, ha⟩ := (d.dense_coordinate 0).exists_mem_open hH hHne
  exact ⟨lift (b k), hHW _ ha, ⟨k, rfl⟩⟩

theorem tendsto_right (k : ℕ) :
    Tendsto (fun c ↦ (c, cuts c)) (𝓝[Ioi (b k)] (b k)) (𝓝 (b k, rightCuts (b k))) := by
  refine (tendsto_id'.mpr nhdsWithin_le_nhds).prodMk_nhds (tendsto_pi_nhds.mpr ?_)
  intro i
  have he : ∀ᶠ c in 𝓝[Ioi (b k)] (b k), cuts c i = rightCuts (b k) i := by
    rcases lt_or_ge (b k) (b i) with hlt | hge
    · filter_upwards [mem_nhdsWithin_of_mem_nhds (Iio_mem_nhds hlt)] with c hc
      have hle : c ≤ b i := (show c < b i from hc).le
      simp [cuts, rightCuts, hlt, hle]
    · filter_upwards [self_mem_nhdsWithin] with c hc
      have hgt : b i < c := hge.trans_lt hc
      simp [cuts, rightCuts, not_lt_of_ge hge, not_le_of_gt hgt]
  exact tendsto_const_nhds.congr' (he.mono fun _ h ↦ h.symm)

instance : NowhereLocallyCompactSpace Reflection where
  out K hK := by
    apply eq_empty_iff_forall_notMem.mpr
    intro x hx
    obtain ⟨W, hW, he⟩ := isOpen_induced_iff.mp (isOpen_interior (s := K))
    have hxW : x.val ∈ W := by
      change x ∈ Subtype.val ⁻¹' W
      rwa [he]
    have hx' : (x.val.1, cuts x.val.1) ∈ W := by rw [← x.property]; exact hxW
    obtain ⟨H, hH, hHne, hHW⟩ := open_window hW hx'
    obtain ⟨k, ha⟩ := (d.dense_coordinate 0).exists_mem_open hH hHne
    have : NeBot (𝓝[Ioi (b k)] (b k)) :=
      mem_closure_iff_nhdsWithin_neBot.mp (d.right_accumulation (0, k))
    have hc : (b k, rightCuts (b k)) ∈ closure ((Subtype.val : Reflection → Carrier) '' K) := by
      apply mem_closure_of_tendsto (tendsto_right k)
      filter_upwards [mem_nhdsWithin_of_mem_nhds (hH.mem_nhds ha)] with c hc
      refine ⟨lift c, interior_subset ?_, rfl⟩
      rw [← he]
      exact hHW c hc
    rw [(hK.image continuous_subtypeVal).isClosed.closure_eq] at hc
    obtain ⟨y, _, hy⟩ := hc
    have hmem : rightCuts (b k) = cuts (b k) := by
      have hy' : y.val.2 = cuts y.val.1 := y.property
      rw [hy] at hy'
      exact hy'
    have hn := congrFun hmem k
    simp [rightCuts, cuts] at hn

theorem local_port_color (f : d.Space → Bool) (hf : Continuous f) (x : d.Space) :
    ∃ V : Set Reflection, IsOpen V ∧ reflect x ∈ V ∧
      ∀ k, lift (b k) ∈ V → f (d.boundaryPort k) = f x := by
  rcases x.property with ⟨k, hk⟩ | hx
  · have he : x = d.boundaryPort k := Subtype.ext hk.symm
    subst x
    obtain ⟨U, hU, hkU, hfU⟩ := d.traceLaws.port f hf k
    let p : Reflection → Horizontal := fun y ↦ y.val.1
    let a : Reflection → Bool := fun y ↦ y.val.2 k
    refine ⟨p ⁻¹' U ∩ a ⁻¹' {true},
      (hU.preimage (continuous_fst.comp continuous_subtypeVal)).inter
        ((isOpen_discrete _).preimage ((continuous_apply k).comp
          (continuous_snd.comp continuous_subtypeVal))), ?_, ?_⟩
    · exact ⟨hkU, by simp [a, reflect, lift, cuts, StripData.projection, StripData.boundaryPort,
        StripData.port]⟩
    · intro l hl
      have hle : b l ≤ b k := by simpa [a, lift, cuts] using hl.2
      rcases hle.lt_or_eq with hlt | he
      · exact hfU l hl.1 hlt
      · obtain rfl := congrArg Prod.snd (d.coordinate_injective he)
        rfl
  · obtain ⟨U, hU, hxU, hcol⟩ := d.exists_monochrome_window (F := ∅) countable_empty
      (fun _ hp ↦ (d.genericPoints_subset hp).1) Subset.rfl hf
      (d.generic_ray_constant_empty f hf) x hx.1.2
    refine ⟨(fun y : Reflection ↦ y.val.1) ⁻¹' U,
      hU.preimage (continuous_fst.comp continuous_subtypeVal), hxU, ?_⟩
    exact fun k hk ↦ hcol (d.boundaryPort k) hk

theorem binary_factor (f : d.Space → Bool) (hf : Continuous f) :
    ∃ g : Reflection → Bool, Continuous g ∧ f = g ∘ reflect := by
  classical
  let s (y : Reflection) := (reflect_surjective y).choose
  have hs (y : Reflection) : reflect (s y) = y := (reflect_surjective y).choose_spec
  have hl (x : d.Space) : ∃ U : Set Reflection, IsOpen U ∧ reflect x ∈ U ∧
      ∀ y, reflect y ∈ U → f y = f x := by
    obtain ⟨U, hU, hxU, hcolU⟩ := local_port_color f hf x
    refine ⟨U, hU, hxU, fun y hyU ↦ ?_⟩
    obtain ⟨V, hV, hyV, hcolV⟩ := local_port_color f hf y
    obtain ⟨_, ⟨k, rfl⟩, hk⟩ :=
      dense_ports.exists_mem_open (hU.inter hV) ⟨reflect y, hyU, hyV⟩
    exact (hcolV k hk.2).symm.trans (hcolU k hk.1)
  refine ⟨f ∘ s, continuous_def.mpr ?_, ?_⟩
  swap
  · funext x
    obtain ⟨U, _, hxU, hc⟩ := hl x
    have hyU : reflect (s (reflect x)) ∈ U := by
      rwa [hs]
    exact (hc (s (reflect x)) hyU).symm
  intro B hB
  apply isOpen_iff_mem_nhds.mpr
  intro y hy
  obtain ⟨U, hU, hyU, hc⟩ := hl (s y)
  rw [hs] at hyU
  refine Filter.mem_of_superset (hU.mem_nhds hyU) fun z hz ↦ ?_
  change f (s z) ∈ B
  rw [hc (s z) (by rw [hs]; exact hz)]
  exact hy

end Split

open Split

/-- A Polish totally disconnected seed whose binary colorings reflect through the given space.
The marked countable dense set has singleton fibers, which form a closed discrete set in
the seed. -/
theorem exists_seed {R : Type} [TopologicalSpace R] [PolishSpace R] [Nonempty R]
    [ZeroDimensionalSpace R] [NowhereLocallyCompactSpace R] {D : Set R}
    (hc : D.Countable) (hd : Dense D) :
    ∃ (Z : Type) (_ : TopologicalSpace Z), PolishSpace Z ∧ TotallyDisconnectedSpace Z ∧
      ∃ π : Z → R, Continuous π ∧ Function.Surjective π ∧ IsClosed (π ⁻¹' D) ∧
        IsDiscrete (π ⁻¹' D) ∧ (∀ r ∈ D, (π ⁻¹' {r}).Subsingleton) ∧
        ∀ f : Z → Bool, Continuous f → ∃ g : R → Bool, Continuous g ∧ f = g ∘ π := by
  let P := range (fun k ↦ lift (b k))
  have : Nonempty Reflection := ⟨lift (b 0)⟩
  obtain ⟨e₁⟩ :=
    PolishSpaces.nonempty_homeomorph_baireSpace_of_nowhereLocallyCompact_zeroDimensional_polish
      (X := Reflection)
  obtain ⟨e₂⟩ :=
    PolishSpaces.nonempty_homeomorph_baireSpace_of_nowhereLocallyCompact_zeroDimensional_polish
      (X := R)
  let e₀ : Reflection ≃ₜ R := e₁.trans e₂.symm
  have : CountableDenseHomogeneousSpace R :=
    PolishSpaces.nowhereLocallyCompact_zeroDimensional_polish_countableDenseHomogeneous
  obtain ⟨a, ha⟩ := CountableDenseHomogeneousSpace.out (e₀ '' P) D
    ((countable_range _).image e₀) (e₀.surjective.denseRange.dense_image e₀.continuous dense_ports)
    hc hd
  let e := e₀.trans a
  have he : e '' P = D := by
    change (a ∘ e₀) '' P = D
    exact (image_image a e₀ P).symm.trans ha
  let π := e ∘ reflect
  have hport (x : d.Space) (k : ℕ) : reflect x = lift (b k) ↔ x = d.boundaryPort k := by
    constructor
    · intro h
      exact (d.projection_eq_iff x k).mp (congrArg (fun y : Reflection ↦ y.val.1) h)
    · rintro rfl
      rfl
  have hD : π ⁻¹' D = range d.boundaryPort := by
    ext x
    change e (reflect x) ∈ D ↔ _
    rw [← he, e.injective.mem_set_image]
    constructor
    · rintro ⟨k, hk⟩
      exact ⟨k, ((hport x k).mp hk.symm).symm⟩
    · rintro ⟨k, rfl⟩
      exact ⟨k, rfl⟩
  refine ⟨d.Space, inferInstance, inferInstance, inferInstance, π,
    e.continuous.comp continuous_reflect, e.surjective.comp reflect_surjective,
    hD ▸ d.isClosed_boundaryPorts, hD ▸ d.isDiscrete_boundaryPorts, ?_, ?_⟩
  · intro r hr
    obtain ⟨y, ⟨k, rfl⟩, rfl⟩ := he.symm ▸ hr
    intro x hx x' hx'
    exact ((hport x k).mp (e.injective hx)).trans ((hport x' k).mp (e.injective hx')).symm
  · intro f hf
    obtain ⟨g, hg, hfg⟩ := binary_factor f hf
    refine ⟨g ∘ e.symm, hg.comp e.symm.continuous, funext fun x ↦ ?_⟩
    rw [congrFun hfg x]
    change g (reflect x) = g (e.symm (e (reflect x)))
    rw [e.symm_apply_apply]

end TopologyByExample.Conj5Bridge
