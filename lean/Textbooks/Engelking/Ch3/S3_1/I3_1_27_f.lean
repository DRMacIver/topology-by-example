import Engelking.Glossary.Ch3
open Set Topology
namespace Engelking

-- LOCAL DEF
/-- Engelking 3.1.27.f (local): the point `ω₁` of the ordinal space `W`, the largest point of `W`. -/
noncomputable def ordinalWOmega1 : OrdinalW := ⟨Ordinal.omega 1, Set.mem_Iic.2 le_rfl⟩

/-- Engelking 3.1.27.f (cited, Problems 3.12.3(c) and 2.7.5(c), not proved here). The ordinal space
`W` is hereditarily normal: every subspace of `W` is normal. -/
def Cited.ordinalW_isHereditarilyNormal : Prop :=
  IsHereditarilyNormal OrdinalW

-- Helpers. Every open set of `W` containing a point `x ≠ 0` contains a segment `(y, x]`.

private theorem ordinalW_gen_open {U : Set OrdinalW}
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
    exact ⟨ordinalWZero, lt_of_le_of_ne (show (0 : Ordinal) ≤ x.1 from zero_le) (Ne.symm hx0),
      fun _ _ => trivial⟩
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

private theorem ordinalW_exists_Ioc {U : Set OrdinalW} (hU : IsOpen U) {x : OrdinalW}
    (hx : x ∈ U) (hx0 : x ≠ ordinalWZero) :
    ∃ y, y < x ∧ {z | y < z ∧ z ≤ x} ⊆ U :=
  ordinalW_gen_open hU x hx hx0

private theorem ordinalW_omega1_ne_zero : ordinalWOmega1 ≠ ordinalWZero := by
  intro h
  have h' := congrArg Subtype.val h
  exact (Ordinal.omega_pos 1).ne' h'

/-- The successor of a point strictly below `ω₁` is still strictly below `ω₁`, since `ω₁` is a
limit ordinal. -/
private theorem ordinalW_succ_lt {y : OrdinalW} (hy : y < ordinalWOmega1) :
    Order.succ y.1 < Ordinal.omega 1 :=
  (Cardinal.isSuccLimit_omega 1).succ_lt (show y.1 < Ordinal.omega 1 from hy)

/-- Every point strictly below `ω₁` has only countably many predecessors. -/
private theorem ordinalW_countable_Iio {x : OrdinalW} (hx : x ≠ ordinalWOmega1) :
    (Iio x).Countable := by
  have hxlt : x.1 < Ordinal.omega 1 :=
    lt_of_le_of_ne (Set.mem_Iic.1 x.2) (fun h => hx (Subtype.ext h))
  have hxlt' : x.1 < (Cardinal.ord (Cardinal.aleph 1)) := by
    rw [Cardinal.ord_aleph]; exact hxlt
  have hc : Ordinal.card x.1 ≤ Cardinal.aleph0 := Cardinal.lt_aleph_one_iff.1 (Cardinal.lt_ord.1 hxlt')
  have hmk : Cardinal.mk (Set.Iio x.1) ≤ Cardinal.aleph0 := by
    rw [Ordinal.cardinalMk_Iio]
    exact (Cardinal.lift_le.2 hc).trans_eq Cardinal.lift_aleph0
  have hcount : (Set.Iio x.1).Countable := Set.countable_coe_iff.1 (Cardinal.mk_le_aleph0_iff.1 hmk)
  exact (hcount.preimage Subtype.val_injective).mono fun z hz => show z.1 < x.1 from hz

/-- Countable bound: a countable set of ordinals below `ω₁` is bounded by an ordinal below `ω₁`. -/
private theorem ordinal_bound_omega1 (T : Set Ordinal.{0}) (hT : T.Countable)
    (hlt : ∀ a ∈ T, a < Ordinal.omega 1) :
    ∃ γ : Ordinal.{0}, γ < Ordinal.omega 1 ∧ ∀ a ∈ T, a ≤ γ := by
  have hT' : (insert (0 : Ordinal.{0}) T).Countable := hT.insert 0
  obtain ⟨f, hf⟩ := hT'.exists_eq_range (Set.insert_nonempty _ _)
  have hfl : ∀ n, f n < Ordinal.omega 1 := by
    intro n
    have hmem : f n ∈ range f := ⟨n, rfl⟩
    rw [← hf] at hmem
    rcases hmem with h | h
    · rw [h]; exact Ordinal.omega_pos 1
    · exact hlt _ h
  have hcof : Cardinal.mk ℕ < (Ordinal.omega 1).cof := by
    rw [← Cardinal.ord_aleph 1, Cardinal.isRegular_aleph_one.cof_ord, Cardinal.mk_nat]
    exact Cardinal.aleph0_lt_aleph_one
  refine ⟨⨆ n, f n, Ordinal.iSup_lt_of_lt_cof hcof hfl, fun a ha => ?_⟩
  have ha' : a ∈ range f := hf ▸ Set.mem_insert_of_mem _ ha
  obtain ⟨n, rfl⟩ := ha'
  have : Countable (range f) := (Set.countable_range f).to_subtype
  exact le_ciSup (Ordinal.bddAbove_of_small (s := range f)) n

private theorem ordinalW_isBaseAt_countable {x : OrdinalW} (hx : x ≠ ordinalWOmega1) :
    ∃ B : Set (Set OrdinalW), IsBaseAt x B ∧ B.Countable := by
  by_cases h0 : x = ordinalWZero
  · refine ⟨{{ordinalWZero}}, ⟨?_, ?_⟩, Set.countable_singleton _⟩
    · intro U hU
      rw [Set.mem_singleton_iff.1 hU]
      exact ⟨isOpen_ordinalWZero, Set.mem_singleton_iff.2 h0⟩
    · intro V hV
      refine ⟨{ordinalWZero}, Set.mem_singleton _, Set.mem_singleton_iff.2 h0, ?_⟩
      exact Set.singleton_subset_iff.2 (by rw [← h0]; exact hV.2)
  · refine ⟨(fun y => {z | y < z ∧ z ≤ x}) '' Iio x, ⟨?_, ?_⟩, (ordinalW_countable_Iio hx).image _⟩
    · rintro U ⟨y, hy, rfl⟩
      exact ⟨TopologicalSpace.isOpen_generateFrom_of_mem (Or.inl ⟨y, x, hy, rfl⟩), ⟨hy, le_rfl⟩⟩
    · intro V hV
      obtain ⟨y, hy, hsub⟩ := ordinalW_exists_Ioc hV.1 hV.2 h0
      exact ⟨_, ⟨y, hy, rfl⟩, ⟨hy, le_rfl⟩, hsub⟩

private theorem ordinalW_nhds_countable {x : OrdinalW} (hx : x ≠ ordinalWOmega1) :
    (𝓝 x).IsCountablyGenerated := by
  obtain ⟨B, hB, hBc⟩ := ordinalW_isBaseAt_countable hx
  exact Filter.HasCountableBasis.isCountablyGenerated ⟨(isBaseAt_iff.1 hB).2, hBc⟩

/-- Engelking 3.1.27.f. The subspace `W₀ = W ∖ {ω₁}` of the ordinal space is first-countable. -/
theorem ordinalW0_firstCountable : FirstCountable ↥ordinalW0 := by
  refine firstCountable_iff.2 ⟨fun x => ?_⟩
  have hx : (x : OrdinalW) ≠ ordinalWOmega1 := fun h => x.2 (congrArg Subtype.val h)
  rw [nhds_subtype]
  have := ordinalW_nhds_countable hx
  infer_instance

/-- Engelking 3.1.27.f. The ordinal space `W` has no countable base at the point `ω₁`. -/
theorem ordinalW_no_countable_isBaseAt_omega1 :
    ¬ ∃ B : Set (Set OrdinalW), IsBaseAt ordinalWOmega1 B ∧ B.Countable := by
  rintro ⟨B, hB, hBc⟩
  -- every member of `B` contains a point `w ≠ ω₁`
  have hnb : ∀ U : Set OrdinalW, ∃ w : OrdinalW, U ∈ B → w ∈ U ∧ w ≠ ordinalWOmega1 := by
    intro U
    by_cases hU : U ∈ B
    · obtain ⟨hUo, hωU⟩ := hB.1 U hU
      obtain ⟨y, hy, hsub⟩ := ordinalW_exists_Ioc hUo hωU ordinalW_omega1_ne_zero
      let z : OrdinalW := ⟨Order.succ y.1, Set.mem_Iic.2 (ordinalW_succ_lt hy).le⟩
      have hyz : y < z := Order.lt_succ y.1
      have hzω : z ≤ ordinalWOmega1 := (ordinalW_succ_lt hy).le
      have hzne : z ≠ ordinalWOmega1 := fun h => (ordinalW_succ_lt hy).ne (congrArg Subtype.val h)
      exact ⟨z, fun _ => ⟨hsub ⟨hyz, hzω⟩, hzne⟩⟩
    · exact ⟨ordinalWOmega1, fun h => absurd h hU⟩
  choose w hw using hnb
  have hTc : ((fun U => (w U).1) '' B).Countable := hBc.image _
  have hTlt : ∀ a ∈ (fun U => (w U).1) '' B, a < Ordinal.omega 1 := by
    rintro _ ⟨U, hU, rfl⟩
    exact lt_of_le_of_ne (Set.mem_Iic.1 (w U).2) (fun h => (hw U hU).2 (Subtype.ext h))
  obtain ⟨γ, hγ, hle⟩ := ordinal_bound_omega1 _ hTc hTlt
  let γW : OrdinalW := ⟨γ, Set.mem_Iic.2 hγ.le⟩
  have hγω : γW < ordinalWOmega1 := hγ
  have hVn : IsNbhd ordinalWOmega1 {z | γW < z ∧ z ≤ ordinalWOmega1} :=
    ⟨TopologicalSpace.isOpen_generateFrom_of_mem (Or.inl ⟨γW, ordinalWOmega1, hγω, rfl⟩),
      ⟨hγω, le_rfl⟩⟩
  obtain ⟨U, hU, _, hUV⟩ := hB.2 _ hVn
  have h1 : w U ∈ {z | γW < z ∧ z ≤ ordinalWOmega1} := hUV (hw U hU).1
  have h2 : (w U).1 ≤ γ := hle _ ⟨U, hU, rfl⟩
  have h3 : γ < (w U).1 := h1.1
  exact absurd h2 (not_le.2 h3)

/-- Engelking 3.1.27.f. The ordinal space `W` is not a sequential space. -/
theorem ordinalW_not_isSequentialSpace : ¬ IsSequentialSpace OrdinalW := by
  intro h
  -- `W₀` is sequentially closed: no sequence in `W₀` converges to `ω₁`
  have hseq : ∀ s : ℕ → OrdinalW, (∀ n, s n ∈ ordinalW0) → ∀ x ∈ seqLim s, x ∈ ordinalW0 := by
    intro s hs x hx
    by_contra hxW
    have hxω : x.1 = Ordinal.omega 1 := by
      by_contra hne
      exact hxW hne
    have hxeq : x = ordinalWOmega1 := Subtype.ext hxω
    have hT : ∀ n, (s n).1 < Ordinal.omega 1 := fun n =>
      lt_of_le_of_ne (Set.mem_Iic.1 (s n).2) (hs n)
    obtain ⟨γ, hγ, hle⟩ := ordinal_bound_omega1 (range fun n => (s n).1) (Set.countable_range _)
      (by rintro _ ⟨n, rfl⟩; exact hT n)
    let γW : OrdinalW := ⟨γ, Set.mem_Iic.2 hγ.le⟩
    have hγω : γW < ordinalWOmega1 := hγ
    have hVn : IsNbhd ordinalWOmega1 {z | γW < z ∧ z ≤ ordinalWOmega1} :=
      ⟨TopologicalSpace.isOpen_generateFrom_of_mem (Or.inl ⟨γW, ordinalWOmega1, hγω, rfl⟩),
        ⟨hγω, le_rfl⟩⟩
    have hV : {z : OrdinalW | γW < z ∧ z ≤ ordinalWOmega1} ∈ 𝓝 x := by
      rw [hxeq]
      exact hVn.1.mem_nhds hVn.2
    have hev := (mem_seqLim_iff.1 hx).eventually_mem hV
    obtain ⟨n, hn⟩ := hev.exists
    have h1 : γW < s n := hn.1
    have h2 : (s n).1 ≤ γ := hle _ ⟨n, rfl⟩
    exact absurd h2 (not_le.2 h1)
  -- `W₀` is not closed: `ω₁` lies in its closure
  have hnc : ¬ IsClosed ordinalW0 := by
    intro hc
    have hmem : ordinalWOmega1 ∈ closure ordinalW0 := by
      rw [mem_closure_iff]
      intro o ho hωo
      obtain ⟨y, hy, hsub⟩ := ordinalW_exists_Ioc ho hωo ordinalW_omega1_ne_zero
      let z : OrdinalW := ⟨Order.succ y.1, Set.mem_Iic.2 (ordinalW_succ_lt hy).le⟩
      have hyz : y < z := Order.lt_succ y.1
      have hzω : z ≤ ordinalWOmega1 := (ordinalW_succ_lt hy).le
      exact ⟨z, hsub ⟨hyz, hzω⟩, (ordinalW_succ_lt hy).ne⟩
    have h2 : ordinalWOmega1 ∈ ordinalW0 := (hc.closure_subset_iff.2 subset_rfl) hmem
    exact h2 rfl
  exact hnc ((h ordinalW0).2 hseq)

end Engelking
