/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrdinalCovering

/-!
# The compact-open topology on homeomorphisms of an ordinal space

In a noncompact ordinal space with a nonisolated point, shifting the sequence below the first limit
point can be compensated arbitrarily far out. These shifts converge to the identity in the
compact-open topology while their inverses do not.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

universe u

namespace OrdinalTopologySpace

variable {X : Type u} [TopologicalSpace X]

section

variable [LinearOrder X] [WellFoundedLT X] [OrderTopology X]

omit [WellFoundedLT X] in
/-- Shift the first limit sequence from the index `i` on, filling the gap with the successor of
`c` and moving the later finite successors of `c` down. -/
private theorem shift [SuccOrder X] [NoMaxOrder X] {a : ℕ → X} {x : X} (ha : StrictMono a)
    (hx : IsLUB (range a) x)
    (hlow : ∀ y < x, IsOpen {y}) (c : X) (hc : x ≤ c) (i : ℕ) :
    ∃ f : X ≃ₜ X, (∀ k ≥ i, f (a k) = a (k + 1)) ∧ f (Order.succ c) = a i ∧
      ∀ y ≤ c, (∀ k ≥ i, y ≠ a k) → f y = y := by
  classical
  have hax (n) : a n < x := (ha n.lt_succ_self).trans_le (hx.1 ⟨n + 1, rfl⟩)
  let z (j : ℕ) : X := Order.succ^[j + 1] c
  have hzs (j) : z (j + 1) = Order.succ (z j) := Function.iterate_succ_apply' _ _ _
  have hz : StrictMono z := strictMono_nat_of_lt_succ fun j ↦ hzs j ▸ Order.lt_succ _
  have hcz (j) : c < z j := (Order.lt_succ c).trans_le (hz.monotone j.zero_le)
  have hziso (j) : IsOpen {z j} := by
    have : z j = Order.succ (Order.succ^[j] c) := Function.iterate_succ_apply' _ _ _
    rw [this]
    have h : ({Order.succ (Order.succ^[j] c)} : Set X) =
        Iic (Order.succ (Order.succ^[j] c)) ∩ Ioi (Order.succ^[j] c) := by
      ext y
      simp only [mem_singleton_iff, mem_inter_iff, mem_Iic, mem_Ioi, ← Order.succ_le_iff]
      exact ⟨fun h ↦ h ▸ ⟨le_rfl, le_rfl⟩, fun h ↦ le_antisymm h.1 h.2⟩
    rw [h]
    exact SuccOrder.isOpen_Iic.inter isOpen_Ioi
  let s : ℤ → X := fun m ↦ if 0 ≤ m then a (i + m.toNat) else z (-m - 1).toNat
  have sa (m : ℤ) (h : 0 ≤ m) : s m = a (i + m.toNat) := ite_eq_left h
  have sz (m : ℤ) (h : m < 0) : s m = z (-m - 1).toNat := ite_eq_right h.not_ge
  have hac (n j) : a n < z j := (hax n).trans_le (hc.trans (hcz j).le)
  have hs : Function.Injective s := by
    intro m n h
    rcases lt_or_ge m 0 with hm | hm <;> rcases lt_or_ge n 0 with hn | hn
    · rw [sz m hm, sz n hn] at h; have := hz.injective h; omega
    · rw [sz m hm, sa n hn] at h; exact absurd h.symm (hac _ _).ne
    · rw [sa m hm, sz n hn] at h; exact absurd h (hac _ _).ne
    · rw [sa m hm, sa n hn] at h; have := ha.injective h; omega
  let e : X ≃ X := Equiv.Perm.extendDomain (Equiv.addRight (1 : ℤ)) (Equiv.ofInjective s hs)
  have es (m : ℤ) : e (s m) = s (m + 1) := by
    have := Equiv.Perm.extendDomain_apply_image (Equiv.addRight (1 : ℤ)) (Equiv.ofInjective s hs) m
    simpa using this
  have es' (m : ℤ) : e.symm (s m) = s (m + -1) := by
    rw [Equiv.symm_apply_eq, es, neg_add_cancel_right]
  have en (y) (h : y ∉ range s) : e y = y :=
    Equiv.Perm.extendDomain_apply_not_subtype _ _ h
  have en' (y) (h : y ∉ range s) : e.symm y = y := by
    rw [Equiv.symm_apply_eq, en y h]
  have cont (g : X → X) (δ : ℤ) (h1 : δ ≤ 1) (h2 : -1 ≤ δ) (gs : ∀ m, g (s m) = s (m + δ))
      (gn : ∀ y ∉ range s, g y = y) : Continuous g := by
    rw [continuous_iff_continuousAt]
    intro p
    by_cases hp : IsOpen {p}
    · rw [ContinuousAt, (isOpen_singleton_iff_nhds_eq_pure p).mp hp]
      exact tendsto_pure_nhds g p
    have hpr : p ∉ range s := by
      rintro ⟨m, rfl⟩
      rcases lt_or_ge m 0 with hm | hm
      · exact hp (sz m hm ▸ hziso _)
      · exact hp (sa m hm ▸ hlow _ (hax _))
    have hpx : x ≤ p := le_of_not_gt fun h ↦ hp (hlow p h)
    intro U hU
    rw [gn p hpr] at hU
    obtain ⟨b, hb, hbU⟩ := exists_Ioc_subset_of_mem_nhds hU ⟨a 0, (hax 0).trans_le hpx⟩
    suffices h : ∃ d, b ≤ d ∧ d < p ∧ ∀ m, s m ∈ Ioc d p → s (m + δ) ∈ Ioc b p by
      obtain ⟨d, hbd, hd, h⟩ := h
      change g ⁻¹' U ∈ 𝓝 p
      refine mem_of_superset (SuccOrder.isOpen_Ioc.mem_nhds ⟨hd, le_rfl⟩) fun q hq ↦ hbU ?_
      by_cases hqr : q ∈ range s
      · obtain ⟨m, rfl⟩ := hqr
        rw [gs]; exact h m hq
      · rw [gn q hqr]; exact ⟨hbd.trans_lt hq.1, hq.2⟩
    rcases hpx.eq_or_lt with rfl | hxp
    · obtain ⟨_, ⟨N, rfl⟩, hN⟩ := (lt_isLUB_iff hx).mp hb
      refine ⟨a (i + N + 1), (hN.trans_le (ha.monotone (by omega))).le, hax _, fun m hm ↦ ?_⟩
      rcases lt_or_ge m 0 with h | h
      · rw [sz m h] at hm; exact absurd hm.2 (hc.trans_lt (hcz _)).not_ge
      rw [sa m h] at hm
      have := ha.lt_iff_lt.mp hm.1
      rw [sa _ (by omega)]
      exact ⟨hN.trans_le (ha.monotone (by omega)), (hax _).le⟩
    rcases le_or_gt p c with hpc | hpc
    · refine ⟨max b x, le_max_left _ _, max_lt hb hxp, fun m hm ↦ ?_⟩
      rcases lt_or_ge m 0 with h | h
      · rw [sz m h] at hm; exact absurd (hm.2.trans hpc) (hcz _).not_ge
      · rw [sa m h] at hm; exact absurd ((le_max_right b x).trans_lt hm.1) (hax _).not_gt
    have hzp (j : ℕ) : z j < p := by
      have hne (j : ℕ) : z j ≠ p := fun h ↦ hp (h ▸ hziso j)
      induction j with
      | zero => exact (Order.succ_le_of_lt hpc).lt_of_ne (hne 0)
      | succ j ih => exact (hzs j ▸ Order.succ_le_of_lt ih).lt_of_ne (hne _)
    by_cases hbz : ∃ N, b < z N
    · obtain ⟨N, hN⟩ := hbz
      refine ⟨z (N + 1), (hN.trans (hz N.lt_succ_self)).le, hzp _, fun m hm ↦ ?_⟩
      rcases lt_or_ge m 0 with h | h
      · rw [sz m h] at hm
        have := hz.lt_iff_lt.mp hm.1
        rw [sz _ (by omega)]
        exact ⟨hN.trans_le (hz.monotone (by omega)), (hzp _).le⟩
      · rw [sa m h] at hm; exact absurd hm.1 (hac _ _).not_gt
    · push Not at hbz
      refine ⟨b, le_rfl, hb, fun m hm ↦ ?_⟩
      rcases lt_or_ge m 0 with h | h
      · rw [sz m h] at hm; exact absurd hm.1 (hbz _).not_gt
      · rw [sa m h] at hm; exact absurd (hm.1.trans (hac _ 0)) (hbz 0).not_gt
  refine ⟨⟨e, cont e 1 le_rfl (by norm_num) es en, cont e.symm (-1) (by norm_num) le_rfl es' en'⟩,
    fun k hk ↦ ?_, ?_, fun y hy h ↦ en y ?_⟩
  · have := es ((k - i : ℕ) : ℤ)
    rw [sa _ (by omega), sa _ (by omega)] at this
    rwa [show i + ((k - i : ℕ) : ℤ).toNat = k by omega,
      show i + (((k - i : ℕ) : ℤ) + 1).toNat = k + 1 by omega] at this
  · have := es (-1)
    rw [sz _ (by omega), sa _ (by omega)] at this
    exact this
  · rintro ⟨m, rfl⟩
    rcases lt_or_ge m 0 with hm | hm
    · rw [sz m hm] at hy; exact hy.not_gt (hcz _)
    · exact h _ (by omega) (sa m hm)

/-- The least nonisolated point is the supremum of an increasing sequence. -/
private theorem exists_first_limit [SuccOrder X] [NoMaxOrder X] (hd : ¬ DiscreteTopology X) :
    ∃ (a : ℕ → X) (x : X), StrictMono a ∧ IsLUB (range a) x ∧ ∀ y < x, IsOpen {y} := by
  have hne : {x : X | ¬ IsOpen {x}}.Nonempty := by
    by_contra h
    exact hd (discreteTopology_iff_isOpen_singleton.mpr fun x ↦ by
      by_contra hx; exact h ⟨x, hx⟩)
  obtain ⟨x, hx, hmin⟩ := WellFounded.has_min (wellFounded_lt (α := X)) _ hne
  have hlow (y) (hy : y < x) : IsOpen {y} := by by_contra h; exact hmin y h hy
  obtain ⟨m, -, hm⟩ := WellFounded.has_min (wellFounded_lt (α := X)) univ ⟨x, trivial⟩
  replace hm (y) : m ≤ y := not_lt.mp (hm y trivial)
  have hsucc (d : X) : IsOpen {Order.succ d} := by
    have h : ({Order.succ d} : Set X) = Iic (Order.succ d) ∩ Ioi d := by
      ext y
      simp only [mem_singleton_iff, mem_inter_iff, mem_Iic, mem_Ioi, ← Order.succ_le_iff]
      exact ⟨fun h ↦ h ▸ ⟨le_rfl, le_rfl⟩, fun h ↦ le_antisymm h.1 h.2⟩
    rw [h]
    exact SuccOrder.isOpen_Iic.inter isOpen_Ioi
  have hsm (n : ℕ) : Order.succ^[n + 1] m = Order.succ (Order.succ^[n] m) :=
    Function.iterate_succ_apply' _ _ _
  have ha : StrictMono fun n ↦ Order.succ^[n] m :=
    strictMono_nat_of_lt_succ fun n ↦ hsm n ▸ Order.lt_succ _
  have hax (n : ℕ) : Order.succ^[n] m < x := by
    induction n with
    | zero =>
      refine (hm x).lt_of_ne fun h ↦ hx ?_
      change m = x at h
      have : ({x} : Set X) = Iic x := by
        ext y; exact ⟨fun h ↦ h.le, fun hy ↦ le_antisymm hy (h ▸ hm y)⟩
      rw [this]; exact SuccOrder.isOpen_Iic
    | succ n ih =>
      refine (hsm n ▸ Order.succ_le_of_lt ih).lt_of_ne fun h ↦ hx ?_
      rw [← h, hsm]; exact hsucc _
  refine ⟨_, x, ha, ⟨by rintro _ ⟨n, rfl⟩; exact (hax n).le, fun u hu ↦ ?_⟩, hlow⟩
  by_contra! hux
  obtain ⟨v, hv, hvmin⟩ := WellFounded.has_min (wellFounded_lt (α := X))
    (upperBounds (range fun n ↦ Order.succ^[n] m)) ⟨u, hu⟩
  have hvu : v ≤ u := not_lt.mp (hvmin u hu)
  have hlt (n) : Order.succ^[n] m < v := (ha n.lt_succ_self).trans_le (hv ⟨n + 1, rfl⟩)
  obtain ⟨d, hd, hdv⟩ := exists_Ioc_subset_of_mem_nhds
    ((hlow v (hvu.trans_lt hux)).mem_nhds rfl) ⟨_, hlt 0⟩
  have hvd : Order.succ d = v := hdv ⟨Order.lt_succ d, Order.succ_le_of_lt hd⟩
  have : ¬ d ∈ upperBounds (range fun n ↦ Order.succ^[n] m) := fun h ↦ hvmin d h hd
  simp only [mem_upperBounds, forall_mem_range, not_forall, not_le] at this
  obtain ⟨n, hn⟩ := this
  exact ((Order.succ_le_of_lt hn).trans_lt (hlt n)).ne hvd

/-- Continuous inversion fails at the identity when there is a nonisolated point. -/
private theorem discrete_of_compactOpen [NoMaxOrder X] [CompactOpenHomeoGroup X] :
    DiscreteTopology X := by
  let : SuccOrder X := SuccOrder.ofLinearWellFoundedLT X
  by_contra hd
  obtain ⟨a, x, ha, hx, hlow⟩ := exists_first_limit hd
  have hax (n) : a n < x := (ha n.lt_succ_self).trans_le (hx.1 ⟨n + 1, rfl⟩)
  have ht : Tendsto a atTop (𝓝 x) := tendsto_atTop_isLUB ha.monotone hx
  choose F hF1 hF2 hF3 using fun q : ℕ × X ↦ shift ha hx hlow (max q.2 x) (le_max_right _ _) q.1
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  have : Nonempty X := ⟨x⟩
  have hlim : Tendsto F atTop (𝓝 (Homeomorph.refl X)) := by
    rw [nhds_induced, tendsto_comap_iff, ContinuousMap.tendsto_nhds_compactOpen]
    intro K hK U hU hKU
    obtain ⟨c, hc⟩ := hK.bddAbove
    have key : ∀ᶠ k in atTop, a k ∈ K → a (k + 1) ∈ U := by
      by_cases hxU : x ∈ U
      · filter_upwards [(ht.comp (tendsto_add_atTop_nat 1)).eventually (hU.mem_nhds hxU)]
          with k hk _ using hk
      · filter_upwards [ht.eventually (hK.isClosed.isOpen_compl.mem_nhds fun h ↦ hxU (hKU h))]
          with k hk h using absurd h hk
    obtain ⟨N, hN⟩ := eventually_atTop.mp key
    filter_upwards [eventually_ge_atTop (N, c)] with q hq y hy
    change F q y ∈ U
    by_cases h : ∃ k ≥ q.1, y = a k
    · obtain ⟨k, hk, rfl⟩ := h
      rw [hF1 q k hk]; exact hN k (hq.1.trans hk) hy
    · push Not at h
      rw [hF3 q y (((hc hy).trans hq.2).trans (le_max_left _ _)) h]
      exact hKU hy
  have hinv := (CompactOpenHomeoGroup.continuous_symm (X := X)).tendsto
    (Homeomorph.refl X) |>.comp hlim
  have hKc : IsCompact (Iic x) := WellOrderTopology.compact_initial x
  rw [show (Homeomorph.refl X).symm = Homeomorph.refl X from rfl, nhds_induced, tendsto_comap_iff,
    ContinuousMap.tendsto_nhds_compactOpen] at hinv
  obtain ⟨q, hq⟩ := (hinv (Iic x) hKc (Iic x) SuccOrder.isOpen_Iic fun _ h ↦ h).exists
  have := hq (hax q.1).le
  change (F q).symm (a q.1) ≤ x at this
  rw [← hF2 q, Homeomorph.symm_apply_apply] at this
  exact ((le_max_right q.2 x).trans_lt (Order.lt_succ _)).not_ge this
end

/-- A noncompact ordinal space whose homeomorphisms form a topological group in the compact-open
topology is discrete. -/
theorem discrete_of_compactOpenHomeoGroup [h : OrdinalTopologySpace X] [CompactOpenHomeoGroup X]
    (hc : ¬ CompactSpace X) : DiscreteTopology X := by
  obtain ⟨_, _, _⟩ := h.out
  have : NoMaxOrder X := WellOrderTopology.noMax hc
  exact discrete_of_compactOpen

end OrdinalTopologySpace

end TopologyByExample
