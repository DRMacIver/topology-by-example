import Engelking.Glossary.Ch5
import Engelking.Ch5.S5_1.I5_1_21
import Engelking.Ch5.S5_1.I5_1_40
import Engelking.Ch5.S5_2.I5_2_7
import Engelking.Ch5.S5_2.I5_2_D_paracompact_implies_countably_paracompact
open Set Topology
namespace Engelking

universe u

/-! Helpers for the ordinal space `W`. The earlier files that prove compactness and normality of
`W` and `W₀` declare public names that clash with the statements below, so the arguments are
restated here under private names. -/

private instance i5d_wellFoundedLT : WellFoundedLT OrdinalW :=
  inferInstanceAs (WellFoundedLT (Set.Iic (Ordinal.omega 1)))

private theorem i5d_zero_le (z : OrdinalW) : ordinalWZero ≤ z :=
  show (0 : Ordinal) ≤ z.1 from zero_le

/-- The top point `ω₁` of `W`. -/
private noncomputable def i5d_top : OrdinalW := ⟨Ordinal.omega 1, Set.mem_Iic.2 le_rfl⟩

private theorem i5d_le_top (z : OrdinalW) : z ≤ i5d_top :=
  show z.1 ≤ Ordinal.omega 1 from Set.mem_Iic.1 z.2

/-- Every open set of `W` containing a point `x ≠ 0` contains a whole segment `(y, x]`. -/
private theorem i5d_gen_open {U : Set OrdinalW}
    (hU : TopologicalSpace.GenerateOpen ordinalWBase U) :
    ∀ x ∈ U, x ≠ ordinalWZero → ∃ y, y < x ∧ {z | y < z ∧ z ≤ x} ⊆ U := by
  induction hU with
  | basic s hs =>
    intro x hx hx0
    rcases hs with ⟨y, x', _, rfl⟩ | hs0
    · obtain ⟨h1, h2⟩ := hx
      exact ⟨y, h1, fun z hz => ⟨hz.1, hz.2.trans h2⟩⟩
    · rw [Set.mem_singleton_iff] at hs0
      subst hs0
      exact absurd (Set.mem_singleton_iff.1 hx) hx0
  | univ =>
    intro x _ hx0
    exact ⟨ordinalWZero, lt_of_le_of_ne (i5d_zero_le x) (Ne.symm hx0), fun _ _ => trivial⟩
  | inter s t _ _ ihs iht =>
    intro x hx hx0
    obtain ⟨ys, hys, hsub⟩ := ihs x hx.1 hx0
    obtain ⟨yt, hyt, htsub⟩ := iht x hx.2 hx0
    refine ⟨max ys yt, max_lt hys hyt, fun z hz => ⟨?_, ?_⟩⟩
    · exact hsub ⟨lt_of_le_of_lt (le_max_left ys yt) hz.1, hz.2⟩
    · exact htsub ⟨lt_of_le_of_lt (le_max_right ys yt) hz.1, hz.2⟩
  | sUnion S _ ih =>
    intro x hx hx0
    obtain ⟨s, hs, hxs⟩ := hx
    obtain ⟨y, hy, hsub⟩ := ih s hs x hxs hx0
    exact ⟨y, hy, fun z hz => ⟨s, hs, hsub hz⟩⟩

private theorem i5d_exists_Ioc {U : Set OrdinalW} (hU : IsOpen U) {x : OrdinalW}
    (hx : x ∈ U) (hx0 : x ≠ ordinalWZero) :
    ∃ y, y < x ∧ {z | y < z ∧ z ≤ x} ⊆ U :=
  i5d_gen_open hU x hx hx0

/-- Separation of two points `a < b`. -/
private theorem i5d_sep {a b : OrdinalW} (hab : a < b) :
    ∃ u v : Set OrdinalW, IsOpen u ∧ IsOpen v ∧ a ∈ u ∧ b ∈ v ∧ Disjoint u v := by
  by_cases ha : a = ordinalWZero
  · refine ⟨{ordinalWZero}, {z | a < z ∧ z ≤ b}, isOpen_ordinalWZero,
      TopologicalSpace.isOpen_generateFrom_of_mem (Or.inl ⟨a, b, hab, rfl⟩), ?_, ⟨hab, le_rfl⟩, ?_⟩
    · rw [Set.mem_singleton_iff, ha]
    · rw [Set.disjoint_left]
      intro z hz hz'
      obtain ⟨h1, -⟩ := hz'
      rw [Set.mem_singleton_iff.1 hz, ha] at h1
      exact lt_irrefl _ h1
  · have ha' : ordinalWZero < a := lt_of_le_of_ne (i5d_zero_le a) (Ne.symm ha)
    refine ⟨{z | ordinalWZero < z ∧ z ≤ a}, {z | a < z ∧ z ≤ b},
      TopologicalSpace.isOpen_generateFrom_of_mem (Or.inl ⟨ordinalWZero, a, ha', rfl⟩),
      TopologicalSpace.isOpen_generateFrom_of_mem (Or.inl ⟨a, b, hab, rfl⟩), ⟨ha', le_rfl⟩,
      ⟨hab, le_rfl⟩, ?_⟩
    rw [Set.disjoint_left]
    intro z hz hz'
    exact (lt_irrefl a) (lt_of_lt_of_le hz'.1 hz.2)

private theorem i5d_t2 : T2Space OrdinalW := by
  refine ⟨fun x y hxy => ?_⟩
  rcases lt_or_gt_of_ne hxy with h | h
  · obtain ⟨u, v, hu, hv, hxu, hyv, hd⟩ := i5d_sep h
    exact ⟨u, v, hu, hv, hxu, hyv, hd⟩
  · obtain ⟨u, v, hu, hv, hyu, hxv, hd⟩ := i5d_sep h
    exact ⟨v, u, hv, hu, hxv, hyu, hd.symm⟩

/-- Transfinite argument: for every open cover, the initial segment `[0, x]` is covered by finitely
many members, for every `x ∈ W`. -/
private theorem i5d_cover_finite {S : Type 1} (U : S → Set OrdinalW)
    (hU : ∀ s, IsOpen (U s)) (hcov : Engelking.IsCover U) :
    ∃ T : Finset S, ⋃ s ∈ T, U s = univ := by
  classical
  have hcov' : ⋃ s, U s = univ := hcov
  have key : ∀ x : OrdinalW, ∃ T : Finset S, ∀ z, z ≤ x → z ∈ ⋃ s ∈ T, U s := by
    intro x
    refine WellFoundedLT.induction (motive := fun x => ∃ T : Finset S, ∀ z, z ≤ x → z ∈ ⋃ s ∈ T, U s)
      x ?_
    intro x ih
    have hx : x ∈ ⋃ s, U s := by rw [hcov']; exact mem_univ x
    obtain ⟨s0, hs0⟩ := mem_iUnion.1 hx
    by_cases hx0 : x = ordinalWZero
    · refine ⟨{s0}, fun z hz => ?_⟩
      have hxz : x ≤ z := by rw [hx0]; exact i5d_zero_le z
      have hzx : z = x := le_antisymm hz hxz
      exact mem_iUnion₂.2 ⟨s0, Finset.mem_singleton_self s0, by rw [hzx]; exact hs0⟩
    · obtain ⟨y, hyx, hsub⟩ := i5d_exists_Ioc (hU s0) hs0 hx0
      obtain ⟨T, hT⟩ := ih y hyx
      refine ⟨insert s0 T, fun z hz => ?_⟩
      rcases le_or_gt z y with h | h
      · obtain ⟨s, hs, hzs⟩ := mem_iUnion₂.1 (hT z h)
        exact mem_iUnion₂.2 ⟨s, Finset.mem_insert_of_mem hs, hzs⟩
      · exact mem_iUnion₂.2 ⟨s0, Finset.mem_insert_self s0 T,
          hsub (show z ∈ {z | y < z ∧ z ≤ x} from ⟨h, hz⟩)⟩
  obtain ⟨T, hT⟩ := key i5d_top
  refine ⟨T, Set.eq_univ_of_forall fun z => hT z (i5d_le_top z)⟩

/-- Engelking 5.2.D.second-countability-essential: the space `W` of all ordinals `≤ ω₁` is compact.
(This is Engelking 3.1.27.a, restated here.) -/
theorem ordinalW_isCompactSpace' : IsCompactSpace OrdinalW := by
  rw [Engelking.isCompactSpace_iff]
  exact ⟨i5d_t2, Engelking.compactSpace_iff_finite_subcover.2
    (fun {S} U hU hcov => i5d_cover_finite U hU hcov)⟩

/-! Normality of `W₀`, restated from Engelking 3.1.27.b. -/

private theorem i5d_val_le (x : OrdinalW) : x.1 ≤ Ordinal.omega 1 := Set.mem_Iic.1 x.2

/-- The top point `ω₁` of `W`, as a noncomputable definition. -/
private noncomputable def i5d_wTop : OrdinalW := ⟨Ordinal.omega 1, Set.mem_Iic.2 le_rfl⟩

private theorem i5d_lt_wTop (x : OrdinalW) : x < i5d_wTop ↔ x.1 ≠ Ordinal.omega 1 := by
  show x.1 < Ordinal.omega 1 ↔ _
  exact ⟨fun h => h.ne, fun h => lt_of_le_of_ne (i5d_val_le x) h⟩

/-- Open rays of `W` are open in the base topology. -/
private lemma i5d_Ioi_open (a : OrdinalW) : IsOpen {z : OrdinalW | a < z} := by
  rw [isOpen_iff_forall_mem_open]
  intro z hz
  refine ⟨{w | a < w ∧ w ≤ z}, fun w hw => hw.1, ?_, hz, le_rfl⟩
  exact TopologicalSpace.isOpen_generateFrom_of_mem (Or.inl ⟨a, z, hz, rfl⟩)

private lemma i5d_Iio_open (a : OrdinalW) : IsOpen {z : OrdinalW | z < a} := by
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

private lemma i5d_pre_Ioi (a : OrdinalW) :
    IsOpen[Preorder.topology OrdinalW] {z : OrdinalW | a < z} :=
  TopologicalSpace.isOpen_generateFrom_of_mem ⟨a, Or.inl rfl⟩

private lemma i5d_pre_Iio (a : OrdinalW) :
    IsOpen[Preorder.topology OrdinalW] {z : OrdinalW | z < a} :=
  TopologicalSpace.isOpen_generateFrom_of_mem ⟨a, Or.inr rfl⟩

/-- The base topology of `W` is the order topology. -/
private lemma i5d_topology_eq :
    (inferInstance : TopologicalSpace OrdinalW) = Preorder.topology OrdinalW := by
  apply le_antisymm
  · unfold Preorder.topology
    refine le_generateFrom ?_
    rintro S ⟨a, rfl | rfl⟩
    · exact i5d_Ioi_open a
    · exact i5d_Iio_open a
  · show _ ≤ TopologicalSpace.generateFrom ordinalWBase
    refine le_generateFrom ?_
    rintro S (⟨y, x, hyx, rfl⟩ | rfl)
    · by_cases hx : x.1 = Ordinal.omega 1
      · have hset : {w : OrdinalW | y < w ∧ w ≤ x} = {w | y < w} := by
          ext w
          refine ⟨fun h => h.1, fun h => ⟨h, ?_⟩⟩
          show w.1 ≤ x.1
          rw [hx]
          exact i5d_val_le w
        rw [hset]
        exact i5d_pre_Ioi y
      · have hx' : x.1 < Ordinal.omega 1 := lt_of_le_of_ne (i5d_val_le x) hx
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
          (i5d_pre_Ioi y) (i5d_pre_Iio x')
    · let one : OrdinalW :=
        ⟨1, Set.mem_Iic.2 (Ordinal.one_lt_omega0.trans Ordinal.omega0_lt_omega_one).le⟩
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
      exact i5d_pre_Iio one

private instance i5d_orderTopology : OrderTopology OrdinalW := ⟨i5d_topology_eq⟩

/-- Closure criterion in an order topology: a point that is a limit from below of `S`. -/
private lemma i5d_mem_closure {S : Set OrdinalW} {p : OrdinalW} (hpos : ∃ l, l < p)
    (h : ∀ y : OrdinalW, y < p → ∃ s ∈ S, y < s ∧ s ≤ p) : p ∈ closure S := by
  rw [mem_closure_iff]
  intro U hU hpU
  obtain ⟨l, hl, hsub⟩ := exists_Ioc_subset_of_mem_nhds (hU.mem_nhds hpU) hpos
  obtain ⟨s, hsS, hls, hsp⟩ := h l hl
  exact ⟨s, hsub ⟨hls, hsp⟩, hsS⟩

/-- A point of `W₀` in the closure in `W` of a set closed in `W₀` lies in that set. -/
private lemma i5d_mem_of_closure {A : Set ↥ordinalW0} (hA : IsClosed A) {p : OrdinalW}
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
private lemma i5d_not_both_cofinal {A B : Set ↥ordinalW0} (hA : IsClosed A) (hB : IsClosed B)
    (hAB : A ∩ B = ∅)
    (hpA : i5d_wTop ∈ closure (Subtype.val '' A : Set OrdinalW))
    (hpB : i5d_wTop ∈ closure (Subtype.val '' B : Set OrdinalW)) : False := by
  have unbA : ∀ g : ↥ordinalW0, ∃ a : ↥ordinalW0, a ∈ A ∧ g.1 < a.1 := by
    intro g
    have hg : g.1 < i5d_wTop := (i5d_lt_wTop _).2 g.2
    obtain ⟨z, hz, a, ha, rfl⟩ := (mem_closure_iff.1 hpA) {z | g.1 < z} (i5d_Ioi_open _) hg
    exact ⟨a, ha, hz⟩
  have unbB : ∀ g : ↥ordinalW0, ∃ b : ↥ordinalW0, b ∈ B ∧ g.1 < b.1 := by
    intro g
    have hg : g.1 < i5d_wTop := (i5d_lt_wTop _).2 g.2
    obtain ⟨z, hz, b, hb, rfl⟩ := (mem_closure_iff.1 hpB) {z | g.1 < z} (i5d_Ioi_open _) hg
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
  have hlt : ∀ n, (a n).1.1 < Ordinal.omega 1 := fun n => lt_of_le_of_ne (i5d_val_le _) (a n).2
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
    apply i5d_mem_closure hpos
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
    apply i5d_mem_closure hpos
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
  obtain ⟨a', ha'A, ha'p⟩ := i5d_mem_of_closure hA hcA hpW0
  obtain ⟨b', hb'B, hb'p⟩ := i5d_mem_of_closure hB hcB hpW0
  have hab : a' = b' := Subtype.ext (ha'p.trans hb'p.symm)
  exact (Set.eq_empty_iff_forall_notMem.1 hAB) a' ⟨ha'A, by rw [hab]; exact hb'B⟩

/-- Disjoint closed subsets of `W₀` have disjoint closures in `W`. -/
private lemma i5d_closures_disjoint
    {A B : Set ↥ordinalW0} (hA : IsClosed A) (hB : IsClosed B) (hAB : A ∩ B = ∅) :
    closure (Subtype.val '' A : Set OrdinalW) ∩ closure (Subtype.val '' B : Set OrdinalW) = ∅ := by
  rw [Set.eq_empty_iff_forall_notMem]
  rintro p ⟨hpA, hpB⟩
  by_cases hp : p.1 = Ordinal.omega 1
  · have hpt : p = i5d_wTop := Subtype.ext hp
    rw [hpt] at hpA hpB
    exact i5d_not_both_cofinal hA hB hAB hpA hpB
  · have hp0 : p ∈ ordinalW0 := hp
    obtain ⟨a, haA, hap⟩ := i5d_mem_of_closure hA hpA hp0
    obtain ⟨b, hbB, hbp⟩ := i5d_mem_of_closure hB hpB hp0
    have hab : a = b := Subtype.ext (hap.trans hbp.symm)
    exact (Set.eq_empty_iff_forall_notMem.1 hAB) a ⟨haA, by rw [hab]; exact hbB⟩

/-- Engelking 5.2.D.second-countability-essential: the countable ordinals `W₀` form a normal,
countably paracompact space. -/
theorem ordinalW0_isNormalSpace' : IsNormalSpace ↥ordinalW0 := by
  refine ⟨inferInstance, fun A B hA hB hAB => ?_⟩
  have hcl := i5d_closures_disjoint hA hB hAB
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

/-- Engelking 5.2.D.second-countability-essential: the countable ordinals `W₀` form a countably
paracompact space. -/
theorem ordinalW0_isCountablyParacompact : IsCountablyParacompact ↥ordinalW0 :=
  isCountablyParacompact_of_isCountablyCompactSpace ordinalW0_isCountablyCompact

/-- Engelking 5.2.D.second-countability-essential: the space `W` of all ordinals `≤ ω₁` is not
second-countable, so the second-countability hypothesis of Lemma 5.2.7 is not satisfied by `Y = W`.
Proof: a countable neighbourhood base at `ω₁` would have a countable supremum below `ω₁`, and the
segment above it is a neighbourhood of `ω₁` containing no member of the base. -/
theorem ordinalW_not_secondCountable : ¬ SecondCountable OrdinalW := by
  intro h
  have : SecondCountableTopology OrdinalW := Engelking.secondCountable_iff.1 h
  obtain ⟨u, hu⟩ := (𝓝 i5d_wTop).exists_antitone_basis
  have hl : ∀ n, ∃ l : OrdinalW, l < i5d_wTop ∧ Ioc l i5d_wTop ⊆ u n := fun n =>
    exists_Ioc_subset_of_mem_nhds (hu.toHasBasis.mem_of_mem trivial) ⟨ordinalWZero,
      (i5d_lt_wTop _).2 (lt_trans Ordinal.omega0_pos Ordinal.omega0_lt_omega_one).ne⟩
  choose l hlw hlsub using hl
  have hlt1 : ∀ n, (l n).1 < Ordinal.omega 1 := fun n =>
    lt_of_le_of_ne (i5d_val_le _) ((i5d_lt_wTop _).1 (hlw n))
  have hsl : ∀ n, (Order.succ (l n).1) < Ordinal.omega 1 := fun n =>
    (Cardinal.isSuccLimit_omega 1).succ_lt (hlt1 n)
  let s : ℕ → OrdinalW := fun n => ⟨Order.succ (l n).1, Set.mem_Iic.2 (hsl n).le⟩
  have hls : ∀ n, l n < s n := fun n =>
    show (l n).1 < Order.succ (l n).1 from Order.lt_succ_of_not_isMax (not_isMax _)
  have hsle : ∀ n, s n ≤ i5d_wTop := fun n => show Order.succ (l n).1 ≤ Ordinal.omega 1 from
    (hsl n).le
  have hsmem : ∀ n, s n ∈ u n := fun n => hlsub n ⟨hls n, hsle n⟩
  have hsup : ∀ n, (s n).1 < Ordinal.omega 1 := fun n => hsl n
  have hbdd : BddAbove (Set.range fun n => (s n).1) :=
    ⟨Ordinal.omega 1, by rintro _ ⟨n, rfl⟩; exact (hsup n).le⟩
  have hγ : (⨆ n, (s n).1) < Ordinal.omega 1 :=
    Ordinal.iSup_lt_omega_one (f := fun n => (s n).1) hsup
  let g : OrdinalW := ⟨⨆ n, (s n).1, Set.mem_Iic.2 hγ.le⟩
  have hgO : IsOpen {z : OrdinalW | g < z} := i5d_Ioi_open g
  have hwO : {z : OrdinalW | g < z} ∈ 𝓝 i5d_wTop :=
    hgO.mem_nhds ((i5d_lt_wTop g).2 hγ.ne)
  obtain ⟨i, -, hi⟩ := hu.toHasBasis.mem_iff.1 hwO
  have hgi : g < s i := hi (hsmem i)
  have h1 : (⨆ n, (s n).1) < (s i).1 := hgi
  have h2 : (s i).1 ≤ ⨆ n, (s n).1 := le_ciSup hbdd i
  exact absurd h1 (not_lt.2 h2)

/-- Engelking 5.2.D.second-countability-essential (Example 5.1.40): the Cartesian product `W₀ × W` of
the countable ordinals and the ordinals `≤ ω₁` is not normal. So the second-countability hypothesis
on `Y` in Lemma 5.2.7 cannot be dropped. -/
theorem ordinalW0_prod_ordinalW_not_isNormalSpace' :
    ¬ IsNormalSpace (↥ordinalW0 × OrdinalW) :=
  ordinalW0_prod_ordinalW_not_isNormalSpace

end Engelking
