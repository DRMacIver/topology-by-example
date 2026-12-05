import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_1.I3_1_27
import Engelking.Ch3.S3_10.I3_10_7

open Set Topology Filter

namespace Engelking

/-- The top point `ω₁` of `W`. -/
private noncomputable def topW : OrdinalW := ⟨Ordinal.omega 1, Set.mem_Iic.2 le_rfl⟩

private theorem le_topW (z : OrdinalW) : z ≤ topW :=
  show z.1 ≤ Ordinal.omega 1 from Set.mem_Iic.1 z.2

private theorem topW_not_mem : topW ∉ ordinalW0 := fun h => h rfl

/-- Every point of `W₀` is strictly below `ω₁`. -/
private theorem lt_topW_of_mem {z : OrdinalW} (hz : z ∈ ordinalW0) : z.1 < Ordinal.omega 1 :=
  lt_of_le_of_ne (Set.mem_Iic.1 z.2) hz

/-- A base set containing a point of `W` lies in any open neighbourhood, by the base property. -/
private theorem exists_base_subset {a : OrdinalW} {V : Set OrdinalW} (hV : V ∈ 𝓝 a) :
    ∃ B ∈ ordinalWBase, a ∈ B ∧ B ⊆ V :=
  (isBase_iff_isTopologicalBasis.1 ordinalWBase_isBase).mem_nhds_iff.1 hV

/-- `ω₁` lies in the closure of `W₀`: every neighbourhood of `ω₁` contains a segment `(y, ω₁]`,
which contains the point `y + 1` of `W₀`. -/
private theorem topW_mem_closure : topW ∈ closure ordinalW0 := by
  rw [mem_closure_iff_nhds]
  intro V hV
  obtain ⟨B, hB, haB, hBV⟩ := exists_base_subset hV
  rcases hB with ⟨y, x, hyx, rfl⟩ | hB0
  · have hyt : y.1 < Ordinal.omega 1 := haB.1
    have hlt : y.1 + 1 < Ordinal.omega 1 := (Cardinal.isSuccLimit_omega 1).add_one_lt hyt
    let z : OrdinalW := ⟨y.1 + 1, Set.mem_Iic.2 hlt.le⟩
    have hyz : y < z := show y.1 < y.1 + 1 from lt_add_one _
    have hzx : z ≤ x := le_trans (le_topW z) haB.2
    have hz0 : z ∈ ordinalW0 := show y.1 + 1 ≠ Ordinal.omega 1 from hlt.ne
    exact ⟨z, hBV ⟨hyz, hzx⟩, hz0⟩
  · have h1 : B = {ordinalWZero} := Set.mem_singleton_iff.1 hB0
    subst h1
    have h1' : topW = ordinalWZero := Set.mem_singleton_iff.1 haB
    have h2 : Ordinal.omega 1 = 0 := congrArg Subtype.val h1'
    exact absurd h2 (Ordinal.omega_pos 1).ne'

private theorem not_isClosed_ordinalW0 : ¬ IsClosed ordinalW0 := by
  intro h
  have hm := topW_mem_closure
  rw [h.closure_eq] at hm
  exact topW_not_mem hm

/-- Engelking 3.10.16. The subspace `W₀` of the ordinal space `W` (the countable ordinals) is not
compact. -/
theorem not_isCompactSpace_ordinalW0 : ¬ IsCompactSpace ↥ordinalW0 := by
  intro h
  obtain ⟨_, hc⟩ := isCompactSpace_iff.1 h
  have hcs : IsCompact ordinalW0 := isCompact_iff_compactSpace.2 hc
  have : T2Space OrdinalW := ordinalW_t2Space
  exact not_isClosed_ordinalW0 hcs.isClosed

/-- A sequence in `W₀` has a cluster point in `W₀`. The least ordinal `α` such that infinitely many
terms are `≤ α` exists below `ω₁`, because the sequence is bounded by a countable supremum. -/
private theorem seq_cluster_ordinalW0 (s : ℕ → OrdinalW) (hs : ∀ n, s n ∈ ordinalW0) :
    ∃ a ∈ ordinalW0, ∀ V ∈ 𝓝 a, ∃ᶠ n in atTop, s n ∈ V := by
  classical
  have hlt : ∀ n, (s n).1 < Ordinal.omega 1 := fun n => lt_topW_of_mem (hs n)
  obtain ⟨b, hb_def⟩ : ∃ b, b = ⨆ n, (s n).1 := ⟨_, rfl⟩
  have hb : b < Ordinal.omega 1 := hb_def ▸ Ordinal.iSup_lt_omega_one hlt
  have hbS : ∃ᶠ n in atTop, (s n).1 ≤ b :=
    Eventually.frequently (Eventually.of_forall fun n => hb_def ▸ le_ciSup (Ordinal.bddAbove_of_small (s := Set.range fun n => (s n).1)) n)
  obtain ⟨α, hα_def⟩ : ∃ α, α = sInf {α : Ordinal | ∃ᶠ n in atTop, (s n).1 ≤ α} := ⟨_, rfl⟩
  have hαS : ∃ᶠ n in atTop, (s n).1 ≤ α := by
    have hmem := csInf_mem (s := {α : Ordinal | ∃ᶠ n in atTop, (s n).1 ≤ α}) ⟨b, hbS⟩
    rw [← hα_def] at hmem
    exact hmem
  have hαb : α ≤ b := by
    rw [hα_def]
    exact csInf_le' hbS
  have hαW : α < Ordinal.omega 1 := lt_of_le_of_lt hαb hb
  let a : OrdinalW := ⟨α, Set.mem_Iic.2 hαW.le⟩
  have ha0 : a ∈ ordinalW0 := show α ≠ Ordinal.omega 1 from hαW.ne
  refine ⟨a, ha0, fun V hV => ?_⟩
  obtain ⟨B, hB, haB, hBV⟩ := exists_base_subset hV
  rcases hB with ⟨y, x, hyx, rfl⟩ | hB0
  · have hyα : y.1 < α := haB.1
    have hny : ¬ ∃ᶠ n in atTop, (s n).1 ≤ y.1 := by
      intro h
      have : sInf {α : Ordinal | ∃ᶠ n in atTop, (s n).1 ≤ α} ≤ y.1 := csInf_le' h
      rw [← hα_def] at this
      exact absurd this (not_le.2 hyα)
    have hev : ∀ᶠ n in atTop, y.1 < (s n).1 := by
      filter_upwards [Filter.not_frequently.1 hny] with n hn
      exact not_le.1 hn
    have key : ∃ᶠ n in atTop, s n ∈ {z : OrdinalW | y < z ∧ z ≤ x} :=
      (hαS.and_eventually hev).mono fun n hn => ⟨show y.1 < (s n).1 from hn.2,
        show (s n).1 ≤ x.1 from le_trans hn.1 haB.2⟩
    exact key.mono fun n hn => hBV hn
  · have h1 : B = {ordinalWZero} := Set.mem_singleton_iff.1 hB0
    subst h1
    have hα0 : α = 0 := congrArg Subtype.val (Set.mem_singleton_iff.1 haB)
    exact hαS.mono fun n hn => hBV (Set.mem_singleton_iff.2
      (Subtype.ext (le_antisymm (le_trans hn (le_of_eq hα0)) zero_le)))

/-- Engelking 3.10.16. The subspace `W₀` of the ordinal space `W` is countably compact. -/
theorem isCountablyCompactSpace_ordinalW0 : IsCountablyCompactSpace ↥ordinalW0 := by
  have : T2Space OrdinalW := ordinalW_t2Space
  refine isCountablyCompactSpace_iff.2 ⟨inferInstance, ⟨isCountablyCompact_iff_seq_clusterPt.2
    fun x _ => ?_⟩⟩
  obtain ⟨a, ha, hcl⟩ := seq_cluster_ordinalW0 (fun n => (x n).1) (fun n => (x n).2)
  refine ⟨⟨a, ha⟩, mem_univ _, mapClusterPt_iff_frequently.2 fun U hU => ?_⟩
  obtain ⟨V, hV, hVU⟩ := (mem_nhds_subtype _ _ _).1 hU
  exact (hcl V hV).mono fun n hn => hVU hn

/-- Engelking 3.10.16. The projection of `W₀ × W` onto the second factor `W` is not a closed
mapping. -/
theorem not_isClosedMapping_snd_ordinalW0 :
    ¬ IsClosedMapping (Prod.snd : ↥ordinalW0 × OrdinalW → OrdinalW) := by
  rintro ⟨_, hcl⟩
  have : T2Space OrdinalW := ordinalW_t2Space
  have hF : IsClosed {p : ↥ordinalW0 × OrdinalW | (p.1 : OrdinalW) = p.2} :=
    isClosed_eq (continuous_subtype_val.comp continuous_fst) continuous_snd
  have himg : Prod.snd '' {p : ↥ordinalW0 × OrdinalW | (p.1 : OrdinalW) = p.2} = ordinalW0 := by
    ext y
    constructor
    · rintro ⟨p, hp, rfl⟩
      rw [← hp]
      exact p.1.2
    · intro hy
      exact ⟨(⟨y, hy⟩, y), rfl, rfl⟩
  have := hcl _ hF
  rw [himg] at this
  exact not_isClosed_ordinalW0 this

end Engelking
