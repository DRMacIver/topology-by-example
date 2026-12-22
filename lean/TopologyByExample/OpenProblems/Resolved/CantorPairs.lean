/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples01
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.SeparationMore

/-!
# Unordered pairs in the Cantor set

The points of this space are the two-element subsets of the Cantor set. A neighbourhood of a pair
consists of all pairs contained in an open set that contains it. The space is compact, locally
compact, `T₁` and semiregular, but it is not a Baire space.

* If the two members of a net of pairs converge to distinct points, the net converges to that pair.
  If both converge to the same point, the net converges to every pair containing it. This gives
  compactness of the set of pairs contained in a clopen set, and hence local compactness.
* The set of pairs contained in a clopen set is regular open, because the Cantor set has no
  isolated points.
* Every path is constant: the pairs that do not agree in the first `n` coordinates form a closed
  totally disconnected set, and these sets cover the space.
* The pairs whose members agree in the first `n` coordinates form a dense open set, and no pair
  belongs to all these sets.

A semiregular `T₁` space is semi-Hausdorff, so the space also settles TBE-OP-11314.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.CantorPairs

/-- The Cantor set, as the space of binary sequences. -/
abbrev Cantor : Type := ℕ → Bool

/-- The two-element subsets of the Cantor set. -/
def Pairs : Type := {s : Set Cantor // ∃ x y, x ≠ y ∧ s = {x, y}}

/-- The pairs contained in a given set. -/
def box (U : Set Cantor) : Set Pairs := {s | s.val ⊆ U}

instance : TopologicalSpace Pairs where
  IsOpen W := ∀ s ∈ W, ∃ U, IsOpen U ∧ s ∈ box U ∧ box U ⊆ W
  isOpen_univ := fun _ _ ↦ ⟨univ, isOpen_univ, subset_univ _, subset_univ _⟩
  isOpen_inter := by
    rintro A B hA hB s ⟨hsA, hsB⟩
    obtain ⟨U, hU, hsU, hUA⟩ := hA s hsA
    obtain ⟨V, hV, hsV, hVB⟩ := hB s hsB
    exact ⟨U ∩ V, hU.inter hV, subset_inter hsU hsV,
      fun t ht ↦ ⟨hUA (ht.trans inter_subset_left), hVB (ht.trans inter_subset_right)⟩⟩
  isOpen_sUnion := by
    rintro S hS s ⟨A, hA, hs⟩
    obtain ⟨U, hU, hsU, hUA⟩ := hS A hA s hs
    exact ⟨U, hU, hsU, hUA.trans (subset_sUnion_of_mem hA)⟩

/-- The defining description of open sets. -/
theorem isOpen_iff {W : Set Pairs} :
    IsOpen W ↔ ∀ s ∈ W, ∃ U, IsOpen U ∧ s ∈ box U ∧ box U ⊆ W :=
  Iff.rfl

/-- The pairs contained in an open set form an open set. -/
theorem isOpen_box {U : Set Cantor} (hU : IsOpen U) : IsOpen (box U) :=
  isOpen_iff.mpr fun _ hs ↦ ⟨U, hU, hs, Subset.rfl⟩

/-- The pair of two distinct points. -/
def pair {x y : Cantor} (h : x ≠ y) : Pairs := ⟨{x, y}, x, y, h, rfl⟩

/-- A pair lies in a box when both its members lie in the set. -/
theorem pair_mem_box {x y : Cantor} (h : x ≠ y) {U : Set Cantor} :
    pair h ∈ box U ↔ x ∈ U ∧ y ∈ U := pair_subset_iff

/-- An open subset of the Cantor set contains a second point beside any given one. -/
theorem exists_ne_mem {U : Set Cantor} (hU : IsOpen U) {x : Cantor} (hx : x ∈ U) :
    ∃ y ∈ U, x ≠ y := by
  have ht : Tendsto (fun n ↦ Function.update x n (!x n)) atTop (𝓝 x) := by
    refine tendsto_pi_nhds.mpr fun i ↦ tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_gt_atTop i] with n hn
    rw [Function.update_of_ne hn.ne]
  obtain ⟨n, hn⟩ := (ht.eventually (hU.mem_nhds hx)).exists
  refine ⟨_, hn, fun h ↦ ?_⟩
  have := congrFun h n
  simp at this

instance : T1Space Pairs := by
  refine t1Space_iff_exists_open.mpr fun s t hst ↦ ?_
  obtain ⟨z, hzt, hzs⟩ : ∃ z ∈ t.val, z ∉ s.val := by
    by_contra! h
    obtain ⟨_, x, y, hxy, rfl⟩ := s
    obtain ⟨_, u, v, huv, rfl⟩ := t
    refine hst (Subtype.ext ?_)
    have hu := h u (by simp)
    have hv := h v (by simp)
    change ({x, y} : Set Cantor) = {u, v}
    simp only [mem_insert_iff, mem_singleton_iff] at hu hv
    rcases hu with rfl | rfl <;> rcases hv with rfl | rfl
    · exact (huv rfl).elim
    · rfl
    · exact pair_comm _ _
    · exact (huv rfl).elim
  exact ⟨box {z}ᶜ, isOpen_box isOpen_compl_singleton,
    fun _ hw he ↦ hzs (mem_singleton_iff.mp he ▸ hw), fun h ↦ h hzt rfl⟩

/-- The pairs contained in a clopen set form a regular open set. -/
theorem isRegularOpen_box {U : Set Cantor} (hU : IsClopen U) :
    interior (closure (box U)) = box U := by
  refine Subset.antisymm (fun s hs x hx ↦ ?_)
    (interior_maximal subset_closure (isOpen_box hU.isOpen))
  obtain ⟨V, hV, hsV, h⟩ := isOpen_iff.mp isOpen_interior s hs
  by_contra hxU
  obtain ⟨y, hy, hxy⟩ := exists_ne_mem (hV.inter hU.compl.isOpen) ⟨hsV hx, hxU⟩
  obtain ⟨t, ht, ht'⟩ := mem_closure_iff.mp
    (interior_subset (h ((pair_mem_box hxy).mpr ⟨hsV hx, hy.1⟩))) (box Uᶜ)
    (isOpen_box hU.compl.isOpen) ((pair_mem_box hxy).mpr ⟨hxU, hy.2⟩)
  obtain ⟨_, u, v, _, rfl⟩ := t
  exact ht (mem_insert u {v}) (ht' (mem_insert u {v}))

/-- Boxes over clopen sets form a neighbourhood basis. -/
theorem exists_isClopen {W : Set Pairs} (hW : IsOpen W) {s : Pairs} (hs : s ∈ W) :
    ∃ U, IsClopen U ∧ s ∈ box U ∧ box U ⊆ W := by
  obtain ⟨V, hV, hsV, h⟩ := isOpen_iff.mp hW s hs
  obtain ⟨_, x, y, hxy, rfl⟩ := s
  obtain ⟨A, hA, hxA, hAV⟩ := exists_isClopen_mem_of_isOpen hV (hsV (mem_insert x {y}))
  obtain ⟨B, hB, hyB, hBV⟩ := exists_isClopen_mem_of_isOpen hV
    (hsV (mem_insert_of_mem x (mem_singleton y)))
  exact ⟨A ∪ B, hA.union hB, pair_subset (Or.inl hxA) (Or.inr hyB),
    fun t ht ↦ h (ht.trans (union_subset hAV hBV))⟩

instance : SemiregularSpace Pairs where
  isTopologicalBasis := by
    refine isTopologicalBasis_of_isOpen_of_nhds (fun s hs ↦ ?_) fun s W hs hW ↦ ?_
    · exact (show interior (closure s) = s from hs) ▸ isOpen_interior
    · obtain ⟨U, hU, hsU, h⟩ := exists_isClopen hW hs
      exact ⟨box U, isRegularOpen_box hU, hsU, h⟩

/-- The pairs contained in a clopen set form a compact set. -/
theorem isCompact_box {U : Set Cantor} (hU : IsClopen U) : IsCompact (box U) := by
  refine isCompact_iff_ultrafilter_le_nhds.mpr fun F hF ↦ ?_
  have hb : box U ∈ F := le_principal_iff.mp hF
  choose p q hpq he using fun s : Pairs ↦ s.property
  have hp : p ⁻¹' U ∈ F := mem_of_superset hb fun s hs ↦ hs (he s ▸ mem_insert _ _)
  have hq : q ⁻¹' U ∈ F :=
    mem_of_superset hb fun s hs ↦ hs (he s ▸ mem_insert_of_mem _ (mem_singleton _))
  obtain ⟨x, hx, hFx⟩ := isCompact_iff_ultrafilter_le_nhds.mp hU.isClosed.isCompact (F.map p)
    (le_principal_iff.mpr hp)
  obtain ⟨y, hy, hFy⟩ := isCompact_iff_ultrafilter_le_nhds.mp hU.isClosed.isCompact (F.map q)
    (le_principal_iff.mpr hq)
  obtain ⟨z, hz, hxz, hyz⟩ : ∃ z ∈ U, x ≠ z ∧ (y = x ∨ y = z) := by
    by_cases h : y = x
    · obtain ⟨z, hz, hxz⟩ := exists_ne_mem hU.isOpen hx
      exact ⟨z, hz, hxz, Or.inl h⟩
    · exact ⟨y, hy, Ne.symm h, Or.inr rfl⟩
  refine ⟨pair hxz, (pair_mem_box hxz).mpr ⟨hx, hz⟩, fun W hW ↦ ?_⟩
  obtain ⟨O, hOW, hO, hsO⟩ := mem_nhds_iff.mp hW
  obtain ⟨V, hV, hsV, h⟩ := isOpen_iff.mp hO _ hsO
  obtain ⟨hxV, hzV⟩ := (pair_mem_box hxz).mp hsV
  have hyV : y ∈ V := by rcases hyz with rfl | rfl <;> assumption
  have h₁ : p ⁻¹' V ∈ F := hFx (hV.mem_nhds hxV)
  have h₂ : q ⁻¹' V ∈ F := hFy (hV.mem_nhds hyV)
  refine mem_of_superset (inter_mem h₁ h₂) fun s hs ↦ hOW (h ?_)
  change s.val ⊆ V
  rw [he s]
  exact pair_subset hs.1 hs.2

instance : CompactSpace Pairs :=
  ⟨by simpa [box] using isCompact_box isClopen_univ⟩

instance : LocallyCompactSpace Pairs where
  local_compact_nhds s N hN := by
    obtain ⟨W, hWN, hW, hs⟩ := mem_nhds_iff.mp hN
    obtain ⟨U, hU, hsU, h⟩ := exists_isClopen hW hs
    exact ⟨box U, (isOpen_box hU.isOpen).mem_nhds hsU, h.trans hWN, isCompact_box hU⟩

instance : SemiHausdorffSpace Pairs where
  out s t hst := by
    obtain ⟨U, hU, hs, h⟩ := exists_isClopen isOpen_compl_singleton
      (show s ∈ ({t}ᶜ : Set Pairs) from hst)
    exact ⟨box U, isRegularOpen_box hU, hs, fun ht ↦ h ht rfl⟩

/-- The pairs whose members agree in the first `n` coordinates. -/
def close (n : ℕ) : Set Pairs := {s | ∃ x, s ∈ box (PiNat.cylinder x n)}

/-- The set of pairs agreeing to a given length is open. -/
theorem isOpen_close (n : ℕ) : IsOpen (close n) :=
  isOpen_iff.mpr fun _ ⟨x, hx⟩ ↦
    ⟨_, PiNat.isOpen_cylinder (fun _ : ℕ ↦ Bool) x n, hx, fun _ ht ↦ ⟨x, ht⟩⟩

/-- The set of pairs agreeing to a given length is dense. -/
theorem dense_close (n : ℕ) : Dense (close n) := by
  refine dense_iff_inter_open.mpr ?_
  rintro W hW ⟨s, hs⟩
  obtain ⟨V, hV, hsV, h⟩ := isOpen_iff.mp hW s hs
  obtain ⟨_, x, y, _, rfl⟩ := s
  have hx := hsV (mem_insert x {y})
  obtain ⟨z, hz, hxz⟩ := exists_ne_mem
    (hV.inter (PiNat.isOpen_cylinder (fun _ : ℕ ↦ Bool) x n)) ⟨hx, PiNat.self_mem_cylinder x n⟩
  exact ⟨pair hxz, h ((pair_mem_box hxz).mpr ⟨hx, hz.1⟩),
    x, (pair_mem_box hxz).mpr ⟨PiNat.self_mem_cylinder x n, hz.2⟩⟩

/-- No pair agrees to every finite length. -/
theorem iInter_close : ⋂ n, close n = ∅ := by
  refine eq_empty_of_forall_notMem fun s hs ↦ ?_
  obtain ⟨_, x, y, hxy, rfl⟩ := s
  refine hxy (funext fun i ↦ ?_)
  obtain ⟨z, hz⟩ := mem_iInter.mp hs (i + 1)
  have h₁ := PiNat.mem_cylinder_iff.mp (hz (mem_insert x {y})) i (Nat.lt_succ_self i)
  have h₂ := PiNat.mem_cylinder_iff.mp
    (hz (mem_insert_of_mem x (mem_singleton y))) i (Nat.lt_succ_self i)
  exact h₁.trans h₂.symm

/-- The space of pairs is not a Baire space. -/
theorem not_baireSpace : ¬ BaireSpace Pairs := by
  intro _
  have hd := dense_iInter_of_isOpen_nat isOpen_close dense_close
  rw [iInter_close] at hd
  obtain ⟨y, -, hy⟩ := exists_ne_mem isOpen_univ (mem_univ fun _ ↦ false)
  exact not_nonempty_empty (hd.nonempty_iff.mpr ⟨pair hy⟩)

/-- A countably compact, semiregular `T₁` space need not be a Baire space. -/
theorem exists_countablyCompact_semiregular_t1_not_baire :
    ∃ (X : Type) (_ : TopologicalSpace X),
      CountablyCompactSpace X ∧ SemiregularSpace X ∧ T1Space X ∧ ¬ BaireSpace X :=
  ⟨Pairs, inferInstance, inferInstance, inferInstance, inferInstance, not_baireSpace⟩

/-- A weakly locally compact, semiregular `T₁` space need not be a Baire space. -/
theorem exists_weaklyLocallyCompact_semiregular_t1_not_baire :
    ∃ (X : Type) (_ : TopologicalSpace X),
      WeaklyLocallyCompactSpace X ∧ SemiregularSpace X ∧ T1Space X ∧ ¬ BaireSpace X :=
  ⟨Pairs, inferInstance, inferInstance, inferInstance, inferInstance, not_baireSpace⟩

instance : SeqCompactSpace Pairs where
  isSeqCompact_univ := by
    intro s _
    choose p q hpq he using fun n ↦ (s n).property
    obtain ⟨x, φ, hφ, hx⟩ := SeqCompactSpace.tendsto_subseq p
    obtain ⟨y, ψ, hψ, hy⟩ := SeqCompactSpace.tendsto_subseq (q ∘ φ)
    obtain ⟨z, hxz, hyz⟩ : ∃ z, x ≠ z ∧ (y = x ∨ y = z) := by
      by_cases h : y = x
      · obtain ⟨z, -, hxz⟩ := exists_ne_mem isOpen_univ (mem_univ x)
        exact ⟨z, hxz, Or.inl h⟩
      · exact ⟨y, Ne.symm h, Or.inr rfl⟩
    refine ⟨pair hxz, mem_univ _, φ ∘ ψ, hφ.comp hψ, tendsto_nhds.mpr fun W hW hs ↦ ?_⟩
    obtain ⟨V, hV, hsV, h⟩ := isOpen_iff.mp hW _ hs
    obtain ⟨hxV, hzV⟩ := (pair_mem_box hxz).mp hsV
    have hyV : y ∈ V := by rcases hyz with rfl | rfl <;> assumption
    filter_upwards [(hx.comp hψ.tendsto_atTop).eventually (hV.mem_nhds hxV),
      hy.eventually (hV.mem_nhds hyV)] with n h₁ h₂
    refine h ?_
    change (s (φ (ψ n))).val ⊆ V
    rw [he (φ (ψ n))]
    exact pair_subset h₁ h₂

/-- Each set of pairs that do not agree to a given length is totally disconnected. -/
theorem isTotallyDisconnected_compl_close (n : ℕ) : IsTotallyDisconnected (close n)ᶜ := by
  intro K hK hKc s hs t ht
  by_contra hst
  obtain ⟨V, hV, hsV, htV⟩ := t1Space_iff_exists_open.mp inferInstance hst
  obtain ⟨U, hU, hsU, hUV⟩ := isOpen_iff.mp hV s hsV
  obtain ⟨z, hzt, hzU⟩ := not_subset.mp fun h : t.val ⊆ U ↦ htV (hUV h)
  have hzs : s.val ⊆ {z}ᶜ := fun w hw h ↦ hzU (mem_singleton_iff.mp h ▸ hsU hw)
  have hfin : s.val.Finite := by
    obtain ⟨_, x, y, -, rfl⟩ := s
    exact toFinite _
  obtain ⟨C, hC, hzC, hCs⟩ := exists_isClopen_mem_of_isOpen
    (hfin.isClosed.isOpen_compl.inter (PiNat.isOpen_cylinder (fun _ : ℕ ↦ Bool) z n))
    ⟨fun h ↦ hzs h rfl, PiNat.self_mem_cylinder z n⟩
  have hO : IsOpen {r : Pairs | r ∉ close n → ∃ w ∈ r.val, w ∈ C} := by
    refine isOpen_iff.mpr fun r hr ↦ ?_
    by_cases hrn : r ∈ close n
    · obtain ⟨O, hO, hrO, h⟩ := isOpen_iff.mp (isOpen_close n) r hrn
      exact ⟨O, hO, hrO, fun w hw hwn ↦ (hwn (h hw)).elim⟩
    · obtain ⟨c, hcr, hcC⟩ := hr hrn
      obtain ⟨d, hd⟩ : ∃ d, r.val ⊆ C ∪ PiNat.cylinder d n := by
        obtain ⟨x, y, -, hxy⟩ := r.property
        rw [hxy] at hcr ⊢
        rcases hcr with rfl | hcy
        · exact ⟨y, pair_subset (Or.inl hcC) (Or.inr (PiNat.self_mem_cylinder y n))⟩
        · rw [mem_singleton_iff] at hcy
          subst hcy
          exact ⟨x, pair_subset (Or.inr (PiNat.self_mem_cylinder x n)) (Or.inl hcC)⟩
      refine ⟨_, hC.isOpen.union (PiNat.isOpen_cylinder (fun _ : ℕ ↦ Bool) d n), hd,
        fun w hw hwn ↦ ?_⟩
      by_contra! h
      exact hwn ⟨d, fun v hv ↦ (hw hv).resolve_left (h v hv)⟩
  obtain ⟨r, hrK, hr₁, hr₂⟩ := hKc (box Cᶜ) _ (isOpen_box hC.compl.isOpen) hO
    (fun r hr ↦ by
      by_cases h : ∃ w ∈ r.val, w ∈ C
      · exact Or.inr fun _ ↦ h
      · exact Or.inl fun w hw hwC ↦ h ⟨w, hw, hwC⟩)
    ⟨s, hs, fun w hw hwC ↦ (hCs hwC).1 hw⟩ ⟨t, ht, fun _ ↦ ⟨z, hzt, hzC⟩⟩
  obtain ⟨w, hwr, hwC⟩ := hr₂ (hK hrK)
  exact hr₁ hwr hwC

/-- Every path in the space of pairs is constant. -/
instance : TotallyPathDisconnectedSpace Pairs := by
  refine ⟨fun x y ⟨γ⟩ ↦ ?_⟩
  suffices h : IsLocallyConstant γ by
    simpa using h.apply_eq_of_preconnectedSpace 0 1
  let G : Set unitInterval := {t | ∀ᶠ u in 𝓝 t, γ u = γ t}
  have hfib (t : unitInterval) : IsClosed {u | γ u = γ t} :=
    isClosed_singleton.preimage γ.continuous
  have hG : IsOpen G := by
    refine isOpen_iff_mem_nhds.mpr fun t ht ↦ ?_
    filter_upwards [eventually_eventually_nhds.mpr ht, ht] with u hu hut
    filter_upwards [hu] with v hv
    rw [hv, hut]
  suffices h : G = univ by
    refine (IsLocallyConstant.iff_eventually_eq γ).mpr fun t ↦ ?_
    exact (h ▸ mem_univ t : t ∈ G)
  by_contra hne
  have hPne : (Gᶜ).Nonempty := nonempty_compl.mpr hne
  have : Nonempty ↥(Gᶜ) := hPne.to_subtype
  have : CompactSpace ↥(Gᶜ) := isCompact_iff_compactSpace.mp hG.isClosed_compl.isCompact
  obtain ⟨n, ⟨p, hp⟩, hpn⟩ := nonempty_interior_of_iUnion_of_closed
    (f := fun n ↦ {t : ↥(Gᶜ) | γ t ∈ (close n)ᶜ})
    (fun n ↦ (isOpen_close n).isClosed_compl.preimage (γ.continuous.comp continuous_subtypeVal))
    (by
      refine eq_univ_of_forall fun t ↦ ?_
      by_contra h
      have h' : γ t ∈ ⋂ n, close n := by simpa using h
      rwa [iInter_close] at h')
  obtain ⟨O, hO, hpO⟩ := mem_nhds_subtype _ _ _ |>.mp (mem_interior_iff_mem_nhds.mp hpn)
  have : LocallyConnectedSpace unitInterval := locallyConnectedSpace_of_orderTopology
  obtain ⟨J, ⟨hJn, hJc⟩, hJO⟩ :=
    (locallyConnectedSpace_iff_connected_basis.mp inferInstance p).mem_iff.mp hO
  have hJ' : OrdConnected J := hJc.ordConnected
  -- A point off `Gᶜ` has the value of the nearest point of `Gᶜ` on the way to `p`.
  have hval : ∀ t ∈ J, γ t ∈ (close n)ᶜ := by
    intro t ht
    by_cases htG : t ∈ G
    · by_contra hbad
      have hS : IsClopen {u : uIcc p t | γ u = γ t} := by
        refine ⟨(hfib t).preimage continuous_subtypeVal, isOpen_iff_mem_nhds.mpr fun u hu ↦ ?_⟩
        have huG : u.val ∈ G := by
          by_contra huG
          have h := @hpO ⟨u.val, huG⟩ (hJO (hJ'.uIcc_subset (mem_of_mem_nhds hJn) ht u.property))
          exact hbad ((show γ u = γ t from hu) ▸ h)
        filter_upwards [continuous_subtypeVal.continuousAt.preimage_mem_nhds huG] with v hv
        exact (show γ v = γ u from hv).trans hu
      have : PreconnectedSpace (uIcc p t) := isPreconnected_iff_preconnectedSpace.mp
        isPreconnected_uIcc
      have h := hS.eq_univ ⟨⟨t, right_mem_uIcc⟩, rfl⟩
      have hpt : γ p = γ t :=
        (h.symm ▸ mem_univ (⟨p, left_mem_uIcc⟩ : uIcc p t) :
          (⟨p, left_mem_uIcc⟩ : uIcc p t) ∈ {u : uIcc p t | γ u = γ t})
      exact hbad (hpt ▸ @hpO ⟨p, hp⟩ (show p ∈ O from mem_of_mem_nhds hO))
    · exact @hpO ⟨t, htG⟩ (hJO ht)
  refine hp ?_
  change ∀ᶠ u in 𝓝 p, γ u = γ p
  filter_upwards [hJn] with u hu
  exact isTotallyDisconnected_compl_close n (γ '' J) (image_subset_iff.mpr hval)
    (hJc.image γ γ.continuous.continuousOn) (mem_image_of_mem γ hu)
    (mem_image_of_mem γ (mem_of_mem_nhds hJn))

/-- A semiregular space that is compact, sequentially compact and locally compact, and in which
every path is constant, need not be a Baire space. -/
theorem exists_semiregular_totallyPathDisconnected_not_baire :
    ∃ (X : Type) (_ : TopologicalSpace X), CompactSpace X ∧ CountablyCompactSpace X ∧
      SeqCompactSpace X ∧ LocallyCompactSpace X ∧ WeaklyLocallyCompactSpace X ∧
      LocallyRelativelyCompactSpace X ∧ SemiregularSpace X ∧ TotallyPathDisconnectedSpace X ∧
      ¬ BaireSpace X :=
  ⟨Pairs, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance,
    ⟨fun _ ↦ ⟨univ, isOpen_univ, mem_univ _, isClosed_closure.isCompact⟩⟩, inferInstance,
    inferInstance, not_baireSpace⟩

/-- TBE-OP-11314: some locally compact semi-Hausdorff space is not a Baire space. -/
theorem rankedTriple0251 : FrontierMined.RankedTriple0251 :=
  ⟨Pairs, inferInstance, not_baireSpace, inferInstance, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.CantorPairs
