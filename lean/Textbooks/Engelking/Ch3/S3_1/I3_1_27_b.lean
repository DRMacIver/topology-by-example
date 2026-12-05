import Engelking.Glossary.Ch3

open Set Topology

namespace Engelking

/-! Strategy. The topology of `W` is the order topology of `[0, ω₁]`, so Mathlib's
`OrderTopology` gives `T5Space W`, and no compactness is needed. Closures in `W` of `A`, `B` can
only meet at `ω₁`; if they both did, we could build an increasing countable sequence alternating
between `A` and `B` whose supremum `λ < ω₁` lies in both closures, a contradiction. -/

/-- The top point `ω₁` of `W`. -/
private noncomputable def wTop : OrdinalW := ⟨Ordinal.omega 1, Set.mem_Iic.2 le_rfl⟩

private lemma val_le_omega (x : OrdinalW) : x.1 ≤ Ordinal.omega 1 := Set.mem_Iic.1 x.2

private lemma lt_wTop_iff (x : OrdinalW) : x < wTop ↔ x.1 ≠ Ordinal.omega 1 := by
  show x.1 < Ordinal.omega 1 ↔ _
  exact ⟨fun h => h.ne, fun h => lt_of_le_of_ne (val_le_omega x) h⟩

/-- Open rays of `W` are open in the base topology. -/
private lemma isOpen_Ioi_W (a : OrdinalW) : IsOpen {z : OrdinalW | a < z} := by
  rw [isOpen_iff_forall_mem_open]
  intro z hz
  refine ⟨{w | a < w ∧ w ≤ z}, fun w hw => hw.1, ?_, hz, le_rfl⟩
  exact TopologicalSpace.isOpen_generateFrom_of_mem (Or.inl ⟨a, z, hz, rfl⟩)

private lemma isOpen_Iio_W (a : OrdinalW) : IsOpen {z : OrdinalW | z < a} := by
  rw [isOpen_iff_forall_mem_open]
  intro z hz
  by_cases h0 : z = ordinalWZero
  · refine ⟨{ordinalWZero}, ?_, TopologicalSpace.isOpen_generateFrom_of_mem (Or.inr rfl), ?_⟩
    · intro w hw
      have hw' : w = z := (Set.mem_singleton_iff.1 hw).trans h0.symm
      show w < a
      rw [hw']
      exact hz
    · exact Set.mem_singleton_iff.2 h0
  · have hle : ordinalWZero ≤ z := show (0 : Ordinal) ≤ z.1 from zero_le
    have hpos : ordinalWZero < z := lt_of_le_of_ne hle (fun h => h0 h.symm)
    refine ⟨{w | ordinalWZero < w ∧ w ≤ z}, fun w hw => lt_of_le_of_lt hw.2 hz, ?_, ⟨hpos, le_rfl⟩⟩
    exact TopologicalSpace.isOpen_generateFrom_of_mem (Or.inl ⟨ordinalWZero, z, hpos, rfl⟩)

private lemma preorder_isOpen_Ioi (a : OrdinalW) :
    IsOpen[Preorder.topology OrdinalW] {z : OrdinalW | a < z} :=
  TopologicalSpace.isOpen_generateFrom_of_mem ⟨a, Or.inl rfl⟩

private lemma preorder_isOpen_Iio (a : OrdinalW) :
    IsOpen[Preorder.topology OrdinalW] {z : OrdinalW | z < a} :=
  TopologicalSpace.isOpen_generateFrom_of_mem ⟨a, Or.inr rfl⟩

/-- The base topology of `W` is the order topology. -/
private lemma topology_eq_preorder :
    (inferInstance : TopologicalSpace OrdinalW) = Preorder.topology OrdinalW := by
  apply le_antisymm
  · unfold Preorder.topology
    refine le_generateFrom ?_
    rintro S ⟨a, rfl | rfl⟩
    · exact isOpen_Ioi_W a
    · exact isOpen_Iio_W a
  · show _ ≤ TopologicalSpace.generateFrom ordinalWBase
    refine le_generateFrom ?_
    rintro S (⟨y, x, hyx, rfl⟩ | rfl)
    · by_cases hx : x.1 = Ordinal.omega 1
      · have hset : {w : OrdinalW | y < w ∧ w ≤ x} = {w | y < w} := by
          ext w
          refine ⟨fun h => h.1, fun h => ⟨h, ?_⟩⟩
          show w.1 ≤ x.1
          rw [hx]
          exact val_le_omega w
        rw [hset]
        exact preorder_isOpen_Ioi y
      · have hx' : x.1 < Ordinal.omega 1 := lt_of_le_of_ne (val_le_omega x) hx
        let x' : OrdinalW := ⟨Order.succ x.1, Set.mem_Iic.2 (Order.succ_le_of_lt hx')⟩
        have key : ∀ w : OrdinalW, w ≤ x ↔ w < x' := by
          intro w
          show w.1 ≤ x.1 ↔ w.1 < Order.succ x.1
          exact (Order.lt_succ_iff_of_not_isMax (not_isMax _)).symm
        have hset : {w : OrdinalW | y < w ∧ w ≤ x} = {w | y < w} ∩ {w | w < x'} := by
          ext w
          exact ⟨fun h => ⟨h.1, (key w).1 h.2⟩, fun h => ⟨h.1, (key w).2 h.2⟩⟩
        rw [hset]
        exact @IsOpen.inter OrdinalW (Preorder.topology OrdinalW) _ _
          (preorder_isOpen_Ioi y) (preorder_isOpen_Iio x')
    · let one : OrdinalW := ⟨1, Set.mem_Iic.2 (Ordinal.one_lt_omega0.trans Ordinal.omega0_lt_omega_one).le⟩
      have hset : ({ordinalWZero} : Set OrdinalW) = {z | z < one} := by
        ext w
        constructor
        · intro h
          have h0 : w.1 = 0 := congrArg Subtype.val (Set.mem_singleton_iff.1 h)
          show w.1 < 1
          rw [h0]
          exact zero_lt_one
        · intro h
          apply Set.mem_singleton_iff.2
          apply Subtype.ext
          show w.1 = 0
          exact Order.lt_one_iff.1 h
      rw [hset]
      exact preorder_isOpen_Iio one

private instance : OrderTopology OrdinalW := ⟨topology_eq_preorder⟩

/-- Closure criterion in an order topology: a point that is a limit from below of `S`. -/
private lemma mem_closure_of_forall {S : Set OrdinalW} {p : OrdinalW} (hpos : ∃ l, l < p)
    (h : ∀ y : OrdinalW, y < p → ∃ s ∈ S, y < s ∧ s ≤ p) : p ∈ closure S := by
  rw [mem_closure_iff]
  intro U hU hpU
  obtain ⟨l, hl, hsub⟩ := exists_Ioc_subset_of_mem_nhds (hU.mem_nhds hpU) hpos
  obtain ⟨s, hsS, hls, hsp⟩ := h l hl
  exact ⟨s, hsub ⟨hls, hsp⟩, hsS⟩

/-- A point of `W₀` in the closure in `W` of a set closed in `W₀` lies in that set. -/
private lemma mem_of_closure_sub {A : Set ↥ordinalW0} (hA : IsClosed A) {p : OrdinalW}
    (hp : p ∈ closure (Subtype.val '' A : Set OrdinalW)) (hp0 : p ∈ ordinalW0) :
    ∃ a ∈ A, (a : OrdinalW) = p := by
  obtain ⟨C, hC, hAC⟩ := isClosed_induced_iff.1 hA
  have hsub : (Subtype.val '' A : Set OrdinalW) ⊆ C := by
    rintro _ ⟨a, ha, rfl⟩
    rw [← hAC] at ha
    exact ha
  have hpA : (⟨p, hp0⟩ : ↥ordinalW0) ∈ A := by
    rw [← hAC]
    exact closure_minimal hsub hC hp
  exact ⟨_, hpA, rfl⟩

/-- If `A` and `B` are closed in `W₀` and both are cofinal in `W₀`, we get a contradiction. -/
private lemma not_both_cofinal {A B : Set ↥ordinalW0} (hA : IsClosed A) (hB : IsClosed B)
    (hAB : A ∩ B = ∅)
    (hpA : wTop ∈ closure (Subtype.val '' A : Set OrdinalW))
    (hpB : wTop ∈ closure (Subtype.val '' B : Set OrdinalW)) : False := by
  have unbA : ∀ g : ↥ordinalW0, ∃ a : ↥ordinalW0, a ∈ A ∧ g.1 < a.1 := by
    intro g
    have hg : g.1 < wTop := (lt_wTop_iff _).2 g.2
    obtain ⟨z, hz, a, ha, rfl⟩ := (mem_closure_iff.1 hpA) {z | g.1 < z} (isOpen_Ioi_W _) hg
    exact ⟨a, ha, hz⟩
  have unbB : ∀ g : ↥ordinalW0, ∃ b : ↥ordinalW0, b ∈ B ∧ g.1 < b.1 := by
    intro g
    have hg : g.1 < wTop := (lt_wTop_iff _).2 g.2
    obtain ⟨z, hz, b, hb, rfl⟩ := (mem_closure_iff.1 hpB) {z | g.1 < z} (isOpen_Ioi_W _) hg
    exact ⟨b, hb, hz⟩
  choose fA hfAmem hfAlt using unbA
  choose fB hfBmem hfBlt using unbB
  have z0 : ↥ordinalW0 :=
    ⟨ordinalWZero, (lt_trans Ordinal.omega0_pos Ordinal.omega0_lt_omega_one).ne⟩
  let a : ℕ → ↥ordinalW0 := fun n => (fun x => fA (fB x))^[n] z0
  have ha_succ : ∀ n, a (n + 1) = fA (fB (a n)) := fun n => Function.iterate_succ_apply' _ _ _
  have ha_mem : ∀ n, a (n + 1) ∈ A := fun n => by rw [ha_succ]; exact hfAmem _
  have hstep : ∀ n, (a n).1.1 < (a (n + 1)).1.1 := by
    intro n
    have h := (hfBlt (a n)).trans (hfAlt (fB (a n)))
    rw [ha_succ]
    exact h
  have hlt : ∀ n, (a n).1.1 < Ordinal.omega 1 := fun n => lt_of_le_of_ne (val_le_omega _) (a n).2
  obtain ⟨lam, hlam_def⟩ : ∃ l : Ordinal, l = ⨆ n, (a n).1.1 := ⟨_, rfl⟩
  have hbdd : BddAbove (Set.range fun n => (a n).1.1) :=
    ⟨Ordinal.omega 1, by rintro _ ⟨n, rfl⟩; exact (hlt n).le⟩
  have hle : ∀ n, (a n).1.1 ≤ lam := by
    intro n
    rw [hlam_def]
    exact le_ciSup hbdd n
  have hlam : lam < Ordinal.omega 1 := by
    rw [hlam_def]
    exact Ordinal.iSup_lt_omega_one (f := fun n => (a n).1.1) hlt
  let p : OrdinalW := ⟨lam, Set.mem_Iic.2 hlam.le⟩
  have hpos : ∃ l, l < p := ⟨(a 0).1, show (a 0).1.1 < lam from lt_of_lt_of_le (hstep 0) (hle 1)⟩
  have hpW0 : p ∈ ordinalW0 := hlam.ne
  have hcA : p ∈ closure (Subtype.val '' A : Set OrdinalW) := by
    apply mem_closure_of_forall hpos
    intro y hy
    have hy1 : y.1 < lam := hy
    have hy2 : y.1 < ⨆ n, (a n).1.1 := by rw [← hlam_def]; exact hy1
    obtain ⟨n, hn⟩ := exists_lt_of_lt_ciSup hy2
    refine ⟨(a (n + 1)).1, ⟨a (n + 1), ha_mem n, rfl⟩, ?_, ?_⟩
    · show y.1 < (a (n + 1)).1.1
      exact lt_trans hn (hstep n)
    · show (a (n + 1)).1.1 ≤ lam
      exact hle (n + 1)
  have hcB : p ∈ closure (Subtype.val '' B : Set OrdinalW) := by
    apply mem_closure_of_forall hpos
    intro y hy
    have hy1 : y.1 < lam := hy
    have hy2 : y.1 < ⨆ n, (a n).1.1 := by rw [← hlam_def]; exact hy1
    obtain ⟨n, hn⟩ := exists_lt_of_lt_ciSup hy2
    have hfB' : (a n).1.1 < (fB (a n)).1.1 := hfBlt (a n)
    have hnext : (fB (a n)).1.1 < (a (n + 1)).1.1 := by
      rw [ha_succ]
      exact hfAlt (fB (a n))
    refine ⟨(fB (a n)).1, ⟨fB (a n), hfBmem _, rfl⟩, ?_, ?_⟩
    · show y.1 < (fB (a n)).1.1
      exact lt_trans hn hfB'
    · show (fB (a n)).1.1 ≤ lam
      exact le_trans hnext.le (hle (n + 1))
  obtain ⟨a', ha'A, ha'p⟩ := mem_of_closure_sub hA hcA hpW0
  obtain ⟨b', hb'B, hb'p⟩ := mem_of_closure_sub hB hcB hpW0
  have hab : a' = b' := Subtype.ext (ha'p.trans hb'p.symm)
  exact (Set.eq_empty_iff_forall_notMem.1 hAB) a' ⟨ha'A, by rw [hab]; exact hb'B⟩

/-- The closure statement, proved before the normality theorem uses it. -/
private lemma closures_disjoint_aux
    {A B : Set ↥ordinalW0} (hA : IsClosed A) (hB : IsClosed B) (hAB : A ∩ B = ∅) :
    closure (Subtype.val '' A : Set OrdinalW) ∩ closure (Subtype.val '' B : Set OrdinalW) = ∅ := by
  rw [Set.eq_empty_iff_forall_notMem]
  rintro p ⟨hpA, hpB⟩
  by_cases hp : p.1 = Ordinal.omega 1
  · have hpt : p = wTop := Subtype.ext hp
    rw [hpt] at hpA hpB
    exact not_both_cofinal hA hB hAB hpA hpB
  · have hp0 : p ∈ ordinalW0 := hp
    obtain ⟨a, haA, hap⟩ := mem_of_closure_sub hA hpA hp0
    obtain ⟨b, hbB, hbp⟩ := mem_of_closure_sub hB hpB hp0
    have hab : a = b := Subtype.ext (hap.trans hbp.symm)
    exact (Set.eq_empty_iff_forall_notMem.1 hAB) a ⟨haA, by rw [hab]; exact hbB⟩

/-- Engelking 3.1.27.b. The subspace `W₀ = W ∖ {ω₁}` of the ordinal space is normal, in the
book's sense (includes `T₁`). -/
theorem ordinalW0_isNormalSpace :
    Engelking.IsNormalSpace ↥ordinalW0 := by
  refine ⟨inferInstance, fun A B hA hB hAB => ?_⟩
  have hcl := closures_disjoint_aux hA hB hAB
  have hd : Disjoint (closure (Subtype.val '' A : Set OrdinalW))
      (closure (Subtype.val '' B : Set OrdinalW)) :=
    Set.disjoint_iff_inter_eq_empty.2 hcl
  obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ :=
    NormalSpace.normal _ _ isClosed_closure isClosed_closure hd
  refine ⟨Subtype.val ⁻¹' U, Subtype.val ⁻¹' V, hU.preimage continuous_subtype_val,
    hV.preimage continuous_subtype_val, ?_, ?_, ?_⟩
  · intro a ha
    exact hAU (subset_closure ⟨a, ha, rfl⟩)
  · intro b hb
    exact hBV (subset_closure ⟨b, hb, rfl⟩)
  · rw [← Set.preimage_inter, Set.disjoint_iff_inter_eq_empty.1 hUV, Set.preimage_empty]

/-- Engelking 3.1.27.b. If `A` and `B` are disjoint closed subsets of `W₀`, their closures in the
whole space `W` are still disjoint. -/
theorem ordinalW0_closure_disjoint_of_disjoint_closed
    {A B : Set ↥ordinalW0} (hA : IsClosed A) (hB : IsClosed B) (hAB : A ∩ B = ∅) :
    closure (Subtype.val '' A : Set OrdinalW) ∩ closure (Subtype.val '' B : Set OrdinalW) = ∅ := by
  exact closures_disjoint_aux hA hB hAB

end Engelking
