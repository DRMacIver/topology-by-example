/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Avoid
public import TopologyByExample.Forcing.RandomSouslin.Points
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionForcing.Width
import TopologyByExample.Forcing.CreatureQSet.Thin
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive
import TopologyByExample.Forcing.CanjarIteration.Definable
import TopologyByExample.Forcing.Examples.CichonInternal
import TopologyByExample.Forcing.Examples.PFAImpliesOCA
import all TopologyByExample.Forcing.TreeIteration.SouslinPreserve

/-!
# Families of closed sets in a measured extension

Suppose that point-countable families of closed sets omit points in a countable transitive model
`M`, and let `G` be generic for a poset whose conditions are represented by sets of positive
measure. In `M[G]` consider a family of `ℵ₁` closed sets such that every point of `M` lies in only
countably many of them, and such that every basic open set contains, for each index `i`, a point
outside the `i`-th set which is given in advance by the model `M`. Then some point of `M` lies in
none of the sets.

For the proof, let `p` be a condition which forces these properties. For every index `i` and every
natural number `k` consider the closed set of the points `y` such that every initial segment of `y`
is put in the `i`-th set by a condition below `p` whose measure is at least `1/k` times the measure
of `p`. For such a `y` the event that `y` lies in the `i`-th set has the same lower bound. If this
happened for uncountably many `i` with the same `k`, then with positive probability `y` would
lie in uncountably many sets. So these closed sets are a point-countable family in `M`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u v

namespace TopologyByExample.Forcing.PartitionForcing

open TransitiveModel MeasureTheory Filter

/-! ### Forcing a bounded property of a set -/

/-- A bounded property of a set of the extension, with parameters in the model, is forced by some
condition for a set whose elements are decided by a relation of the model. -/
theorem exists_forced_set (M : CTM.{u}) (P : ForcingPoset M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric P G) {Z S : ZFSet.{u}} (hZ : Z ∈ M.carrier)
    (hS : S ∈ (M.extend P hG).carrier) {Φ : (ℕ → ZFSet.{u}) → Prop}
    (hΦ : PureFormula fun _ ↦ Φ) {ν : ℕ → ZFSet.{u}} (hν : ∀ i, ν i ∈ M.carrier)
    (h : Φ (envCons S ν)) :
    ∃ p₀ ∈ G, ∃ E ∈ M.carrier, (∀ z, IsRegularSet P fun p ↦ ZFSet.pair p z ∈ E) ∧
      (∀ z ∈ Z, z ∈ S ↔ ∃ p ∈ G, ZFSet.pair p z ∈ E) ∧
      ∀ G', IsGeneric P G' → p₀ ∈ G' →
        ∃ S', (∀ z ∈ Z, z ∈ S' ↔ ∃ p ∈ G', ZFSet.pair p z ∈ E) ∧ Φ (envCons S' ν) := by
  obtain ⟨σ, hσ, hσn, rfl⟩ := hS
  let Q (p z : ZFSet.{u}) := z ∈ Z ∧ ForcesMem P p (check P.one z) σ
  have hQ : Definable2 M.carrier Q :=
    (((definable3_forcesMem_check M P hZ).reindex
      (fun | 0 => 1 | 1 => 0 | n => n)).spec hσ).of_iff fun _ _ ↦ Iff.rfl
  have hE := pairSep_mem hQ P.P_mem hZ
  have hmem (p z : ZFSet.{u}) : ZFSet.pair p z ∈ ZFSet.pairSep Q P.P Z ↔
      z ∈ Z ∧ ForcesMem P p (check P.one z) σ := by
    constructor
    · intro h
      obtain ⟨_, _, _, _, he, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact h
    · exact fun h ↦ ZFSet.mem_pairSep.mpr ⟨p, h.2.1, z, h.1, rfl, h⟩
  obtain ⟨φ, hφ⟩ := hΦ
  let ρ : ℕ → ZFSet.{u} := envCons σ fun i ↦ check P.one (ν i)
  have hρ : ∀ i, ρ i ∈ M.carrier := by
    rintro (_ | i)
    · exact hσ
    · exact check_mem P.one_mem (hν i)
  have hρn : ∀ i, IsName P.P (ρ i) := by
    rintro (_ | i)
    · exact hσn
    · exact isName_check P.one_mem_P _
  have hreal (G' : Set ZFSet.{u}) (hG' : IsGeneric P G') :
      Realize (M.extend P hG').carrier φ (val G' ∘ ρ) ↔ Φ (envCons (val G' σ) ν) := by
    refine (hφ _ (M.extend P hG').model.trans _ fun i ↦ ⟨_, hρ i, hρn i, rfl⟩).trans ?_
    have he : val G' ∘ ρ = envCons (val G' σ) ν := by
      funext i
      rcases i with _ | i
      · rfl
      · exact val_check hG'.one_mem _
    exact iff_of_eq (congrArg Φ he)
  have hiff (G' : Set ZFSet.{u}) (hG' : IsGeneric P G') : ∀ z ∈ Z, z ∈ val G' σ ↔
      ∃ p ∈ G', ZFSet.pair p z ∈ ZFSet.pairSep Q P.P Z := fun z hz ↦ by
    have ht := truth_mem hG' (check_mem P.one_mem (trans hZ hz)) hσ
      (isName_check P.one_mem_P _) hσn
    rw [val_check hG'.one_mem] at ht
    exact ht.trans (exists_congr fun p ↦ and_congr_right fun _ ↦
      ((hmem _ _).trans (and_iff_right hz)).symm)
  obtain ⟨p₀, hp₀G, hp₀⟩ := (truth_lemma hG φ hρ hρn).mp ((hreal G hG).mpr h)
  refine ⟨p₀, hp₀G, _, hE, fun z ↦ ⟨?_, fun p q hqp h ↦ ?_, fun p hp h ↦ ?_⟩, hiff G hG,
    fun G' hG' hp ↦ ⟨_, hiff G' hG',
      (hreal G' hG').mp ((truth_lemma hG' φ hρ hρn).mpr ⟨p₀, hp, hp₀⟩)⟩⟩
  · by_cases hz : z ∈ Z
    · have hzM := trans hZ hz
      zfdef
    · exact (DefinablePred.mem_const (empty_mem M.carrier) 0).of_iff fun ρ _ ↦
        ⟨fun h ↦ (ZFSet.notMem_empty _ h).elim, fun h ↦ (hz ((hmem _ _).mp h).1).elim⟩
  · obtain ⟨hz, h⟩ := (hmem p z).mp h
    exact (hmem q z).mpr ⟨hz, h.mono hqp⟩
  · obtain ⟨r, -, hr⟩ := h p (.refl hp)
    exact (hmem p z).mpr ⟨((hmem r z).mp hr).1, .of_dense hp fun q _ hqp ↦ by
      obtain ⟨r, hrq, hr⟩ := h q hqp
      exact ⟨r, hrq.mem_left, hrq, ((hmem r z).mp hr).2⟩⟩

/-! ### Measures of the rows -/

/-- A lower bound for the measures of a decreasing sequence holds for the intersection. -/
private theorem le_measureReal_iInter {X : Type*} [MeasurableSpace X] {μ : Measure X}
    [IsProbabilityMeasure μ] {A : ℕ → Set X} (hA : ∀ n, MeasurableSet (A n)) (ha : Antitone A)
    {ε : ℝ} (h : ∀ n, ε ≤ μ.real (A n)) : ε ≤ μ.real (⋂ n, A n) := by
  have ht := tendsto_measure_iInter_atTop (μ := μ) (fun n ↦ (hA n).nullMeasurableSet) ha
    ⟨0, measure_ne_top _ _⟩
  exact ge_of_tendsto' ((ENNReal.tendsto_toReal (measure_ne_top _ _)).comp ht) h

/-- The initial segment of length `n` of a point. -/
private def ini (y : ZFSet.{u}) (n : ℕ) : ZFSet.{u} := restrict y (zfNat n)

private theorem ini_spec {y : ZFSet.{u}} (hy : IsPoint y) (n : ℕ) :
    ini y n ∈ rndBinSeqs.{u} ∧ ini y n ⊆ y ∧ dom (ini y n) = zfNat n := by
  obtain ⟨t, ht, hty, hd⟩ := exists_node hy n
  have : ini y n = t := by
    refine ZFSet.ext fun z ↦ ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩
    · obtain ⟨hzy, a, ha, b, rfl⟩ := mem_restrict.mp hz
      obtain ⟨c, hc⟩ := mem_dom.mp (hd.symm ▸ ha)
      exact (isFunction_of_isFunc hy).2 _ _ _ hzy (hty hc) ▸ hc
    · obtain ⟨a, b, rfl⟩ := (finSeqs_isFunction (node_fin ht)).1 z hz
      exact pair_mem_restrict.mpr ⟨hty hz, hd ▸ mem_dom.mpr ⟨b, hz⟩⟩
  exact this ▸ ⟨ht, hty, hd⟩

private theorem exists_eq_ini {y t : ZFSet.{u}} (hy : IsPoint y) (ht : t ∈ rndBinSeqs.{u})
    (hty : t ⊆ y) : ∃ n, t = ini y n := by
  obtain ⟨n, hn, -⟩ := node_isFunc ht
  obtain ⟨h1, h2, h3⟩ := ini_spec hy n
  have hf := isFunction_of_isFunc hy
  exact ⟨n, ZFSet.ext fun z ↦ ⟨fun h ↦ node_subset hf ht hty h2 (hn.trans h3.symm ▸ fun _ h ↦ h) h,
    fun h ↦ node_subset hf h1 h2 hty (hn.trans h3.symm ▸ fun _ h ↦ h) h⟩⟩

private theorem ini_mono {y : ZFSet.{u}} (hy : IsPoint y) {m n : ℕ} (h : m ≤ n) :
    ini y m ⊆ ini y n := by
  obtain ⟨h1, h2, h3⟩ := ini_spec hy m
  obtain ⟨-, h2', h3'⟩ := ini_spec hy n
  exact node_subset (isFunction_of_isFunc hy) h1 h2 h2' (by
    rw [h3, h3']; exact zfNat_subset_iff.mpr h)

section Rows

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} (m : MeasureRep.{u, v} M.carrier P)
  {p₀ E : ZFSet.{u}}

attribute [local instance] MeasureRep.measurableSpace MeasureRep.isProbabilityMeasure

/-- The condition `q` puts the sequence `t` in the row `i`. -/
private def Puts (E q i t : ZFSet.{u}) : Prop := ZFSet.pair q (ZFSet.pair i t) ∈ E

/-- The condition `q` is below `p₀`, and its measure is at least the measure of `p₀` divided by the
natural number `k`. -/
private def Large (m : MeasureRep.{u, v} M.carrier P) (p₀ q k : ZFSet.{u}) : Prop :=
  P.Le q p₀ ∧ ∃ n : ℕ, k = zfNat n ∧ m.μ.real (m.c p₀) ≤ n * m.μ.real (m.c q)

private theorem definable_large (hp₀ : p₀ ∈ P.P) : Definable2 M.carrier (Large m p₀) := by
  have hp₀M := trans P.P_mem hp₀
  have h1M : zfNat.{u} 1 ∈ M.carrier := trans omega_mem (zfNat_mem_omega 1)
  have h := (((m.compare 1).spec hp₀M).reindex (fun | 0 => 1 | 1 => 0 | n => n)).spec h1M
  have hle := definable_le P
  have h' : Definable2 M.carrier fun q _ ↦ P.Le q p₀ := by zfdef [hle]
  refine (h'.and h).of_iff fun ρ _ ↦ and_congr_right fun hq ↦ ?_
  constructor
  · rintro ⟨-, -, a, b, ha, hb, hab⟩
    obtain rfl := zfNat_injective ha
    exact ⟨b, hb, by simpa using hab⟩
  · rintro ⟨n, hn, h⟩
    exact ⟨hp₀, hq.mem_left, 1, n, rfl, hn, by simpa using h⟩

/-- The event that the initial segments of `y` up to length `n` lie in the row `i`, inside the set
of `p₀`. -/
private def segEvent (m : MeasureRep.{u, v} M.carrier P) (p₀ E i y : ZFSet.{u}) (n : ℕ) :
    Set m.X := m.c p₀ ∩ ⋂ j : ℕ, ⋂ _ : j ≤ n, m.event fun q ↦ Puts E q i (ini y j)

/-- The event that the point `y` lies in the row `i`, inside the set of `p₀`. -/
private def rowEvent (m : MeasureRep.{u, v} M.carrier P) (p₀ E i y : ZFSet.{u}) : Set m.X :=
  ⋂ n : ℕ, segEvent m p₀ E i y n

private theorem measurableSet_segEvent (hp₀ : p₀ ∈ P.P) (i y : ZFSet.{u}) (n : ℕ) :
    MeasurableSet (segEvent m p₀ E i y n) :=
  (m.meas _ hp₀).inter (.iInter fun _ ↦ .iInter fun _ ↦ m.measurableSet_event _)

private theorem antitone_segEvent (i y : ZFSet.{u}) : Antitone (segEvent m p₀ E i y) := by
  intro a b hab x hx
  exact ⟨hx.1, Set.mem_iInter₂.mpr fun j hj ↦ Set.mem_iInter₂.mp hx.2 j (hj.trans hab)⟩

private theorem measurableSet_rowEvent (hp₀ : p₀ ∈ P.P) (i y : ZFSet.{u}) :
    MeasurableSet (rowEvent m p₀ E i y) :=
  .iInter fun n ↦ measurableSet_segEvent m hp₀ i y n

/-- If large conditions put the initial segments of `y` in the row `i`, then the event that `y` lies
in the row is large. -/
private theorem le_rowEvent (hp₀ : p₀ ∈ P.P) {i y : ZFSet.{u}} (hy : IsPoint y) {k : ℕ}
    (h : ∀ n, ∃ q ∈ P.P, Large m p₀ q (zfNat k) ∧ ∀ t ∈ rndBinSeqs.{u}, t ⊆ ini y n →
      Puts E q i t) : 0 < m.μ.real (m.c p₀) / k ∧
      m.μ.real (m.c p₀) / k ≤ m.μ.real (rowEvent m p₀ E i y) := by
  have hpos := m.pos p₀ hp₀
  have hk : (0 : ℝ) < k := by
    obtain ⟨q, -, ⟨-, n, hn, hq⟩, -⟩ := h 0
    obtain rfl := zfNat_injective hn
    refine lt_of_le_of_ne (Nat.cast_nonneg _) fun h0 ↦ ?_
    rw [← h0, zero_mul] at hq
    exact hpos.not_ge hq
  refine ⟨div_pos hpos hk, le_measureReal_iInter (measurableSet_segEvent m hp₀ i y)
    (antitone_segEvent m i y) fun n ↦ ?_⟩
  obtain ⟨q, hq, ⟨hqp, n', hn, hle⟩, hput⟩ := h n
  obtain rfl := zfNat_injective hn
  rw [div_le_iff₀ hk, mul_comm]
  refine hle.trans (mul_le_mul_of_nonneg_left (measureReal_mono ?_) hk.le)
  refine Set.subset_inter (m.mono _ _ hqp) (Set.subset_iInter₂ fun j hj ↦ ?_)
  have hj := hput _ (ini_spec hy j).1 (ini_mono hy hj)
  exact m.subset_event (S := fun q ↦ Puts E q i (ini y j)) hq hj

/-- Points of the event give generic filters in which `y` lies in the row. -/
private theorem of_mem_rowEvent {i y : ZFSet.{u}} (hy : IsPoint y) (hp₀ : p₀ ∈ P.P) {x : m.X}
    (hx : x ∈ rowEvent m p₀ E i y) : p₀ ∈ m.pointFilter x ∧ ∀ t ∈ rndBinSeqs.{u}, t ⊆ y →
      ∃ q ∈ m.pointFilter x, Puts E q i t := by
  have hx := Set.mem_iInter.mp hx
  refine ⟨⟨hp₀, (hx 0).1⟩, fun t ht hty ↦ ?_⟩
  obtain ⟨n, rfl⟩ := exists_eq_ini hy ht hty
  obtain ⟨q, hq, hxq⟩ :=
    Set.mem_iUnion₂.mp (Set.mem_iInter₂.mp (hx n).2 n le_rfl)
  exact ⟨q, ⟨hq.1, hxq⟩, hq.2⟩

/-- If `y` lies in unboundedly many rows with the same bound, then it lies in unboundedly many rows
for some generic filter containing `p₀`. -/
private theorem exists_generic_of_unbounded (hp₀ : p₀ ∈ P.P) {y : ZFSet.{u}} (hy : IsPoint y)
    {k : ℕ} (h : ∀ δ ∈ aleph1In M.carrier, ∃ i ∈ aleph1In M.carrier, i ∉ δ ∧ ∀ n, ∃ q ∈ P.P,
      Large m p₀ q (zfNat k) ∧ ∀ t ∈ rndBinSeqs.{u}, t ⊆ ini y n → Puts E q i t) :
    ∃ G, IsGeneric P G ∧ p₀ ∈ G ∧ ∀ δ ∈ aleph1In M.carrier, ∃ i ∈ aleph1In M.carrier, i ∉ δ ∧
      ∀ t ∈ rndBinSeqs.{u}, t ⊆ y → ∃ q ∈ G, Puts E q i t := by
  have ho := isOrdinal_aleph1In (M := M.carrier)
  have hc : {δ | δ ∈ aleph1In M.carrier}.Countable :=
    M.countable.mono fun _ h ↦ trans aleph1In_mem h
  obtain ⟨d, hd⟩ := hc.exists_eq_range ⟨_, omega_mem_aleph1In⟩
  have hdm (n : ℕ) : d n ∈ aleph1In M.carrier := hd.ge ⟨n, rfl⟩
  have hbound (n : ℕ) : ∃ δ ∈ aleph1In M.carrier, ∀ j ≤ n, d j ⊆ δ := by
    induction n with
    | zero => exact ⟨d 0, hdm 0, fun j hj ↦ Nat.le_zero.mp hj ▸ fun _ h ↦ h⟩
    | succ n ih =>
      obtain ⟨δ, hδ, h⟩ := ih
      have hs {a b : ZFSet.{u}} (hb : b ∈ aleph1In M.carrier) (h : a ∈ b) : a ⊆ b :=
        (ho.mem hb).isTransitive _ h
      rcases (ho.mem hδ).mem_trichotomous (ho.mem (hdm (n + 1))) with h' | h' | h'
      · refine ⟨_, hdm (n + 1), fun j hj ↦ ?_⟩
        rcases Nat.le_succ_iff.mp hj with hj | rfl
        · exact fun _ hz ↦ hs (hdm _) h' (h j hj hz)
        · exact fun _ h ↦ h
      · refine ⟨δ, hδ, fun j hj ↦ ?_⟩
        rcases Nat.le_succ_iff.mp hj with hj | rfl
        · exact h j hj
        · exact h' ▸ fun _ h ↦ h
      · refine ⟨δ, hδ, fun j hj ↦ ?_⟩
        rcases Nat.le_succ_iff.mp hj with hj | rfl
        · exact h j hj
        · exact hs hδ h'
  choose b hb hbd using hbound
  choose i hi hib hiq using fun n ↦ h (b n) (hb n)
  have hle (n : ℕ) := le_rowEvent m hp₀ hy (hiq n)
  let U (n : ℕ) : Set m.X := ⋃ j : ℕ, ⋃ _ : n ≤ j, rowEvent m p₀ E (i j) y
  have hUm (n : ℕ) : MeasurableSet (U n) :=
    .iUnion fun j ↦ .iUnion fun _ ↦ measurableSet_rowEvent m hp₀ _ _
  have hUa : Antitone U := by
    intro a b hab x hx
    obtain ⟨j, hj, hx⟩ := Set.mem_iUnion₂.mp hx
    exact Set.mem_iUnion₂.mpr ⟨j, hab.trans hj, hx⟩
  have hU : m.μ.real (m.c p₀) / k ≤ m.μ.real (⋂ n, U n) :=
    le_measureReal_iInter hUm hUa fun n ↦ (hle n).2.trans (measureReal_mono fun x hx ↦
      Set.mem_iUnion₂.mpr ⟨n, le_rfl, hx⟩)
  have hne : m.μ (⋂ n, U n) ≠ 0 := fun h0 ↦ by
    rw [(measureReal_eq_zero_iff (measure_ne_top _ _)).mpr h0] at hU
    exact (hle 0).1.not_ge hU
  obtain ⟨x, hx, hgen⟩ := ((frequently_ae_mem_iff.mpr hne).and_eventually m.ae_isGeneric).exists
  have hx' := Set.mem_iInter.mp hx
  obtain ⟨j₀, -, hj₀⟩ := Set.mem_iUnion₂.mp (hx' 0)
  refine ⟨_, hgen, (of_mem_rowEvent m hy hp₀ hj₀).1, fun δ hδ ↦ ?_⟩
  obtain ⟨n, rfl⟩ := hd.le hδ
  obtain ⟨j, hj, hxj⟩ := Set.mem_iUnion₂.mp (hx' n)
  exact ⟨i j, hi j, fun h ↦ hib j (hbd j n hj h), (of_mem_rowEvent m hy hp₀ hxj).2⟩

/-- If large conditions put the initial segments of `y` in the row `i`, then some generic filter
containing `p₀` puts `y` in the row. -/
private theorem exists_generic_of_row (hp₀ : p₀ ∈ P.P) {i y : ZFSet.{u}} (hy : IsPoint y)
    {k : ℕ} (h : ∀ n, ∃ q ∈ P.P, Large m p₀ q (zfNat k) ∧ ∀ t ∈ rndBinSeqs.{u}, t ⊆ ini y n →
      Puts E q i t) : ∃ G, IsGeneric P G ∧ p₀ ∈ G ∧ ∀ t ∈ rndBinSeqs.{u}, t ⊆ y →
        ∃ q ∈ G, Puts E q i t := by
  have hle := le_rowEvent m hp₀ hy h
  have hne : m.μ (rowEvent m p₀ E i y) ≠ 0 := fun h0 ↦ by
    have := hle.1.trans_le hle.2
    rw [(measureReal_eq_zero_iff (measure_ne_top _ _)).mpr h0] at this
    exact this.false
  obtain ⟨x, hx, hgen⟩ := ((frequently_ae_mem_iff.mpr hne).and_eventually m.ae_isGeneric).exists
  exact ⟨_, hgen, of_mem_rowEvent m hy hp₀ hx⟩

end Rows

/-! ### A point outside all rows -/

/-- Every point of `X` lies in boundedly many rows of `S`, and points described by `F` lie outside
given rows. -/
private def Sparse (S W B X F : ZFSet.{u}) : Prop :=
  (∀ y ∈ X, ∃ δ ∈ W, ∀ i ∈ W, (∀ t ∈ B, t ⊆ y → ZFSet.pair i t ∈ S) → i ∈ δ) ∧
  ∀ i ∈ W, ∀ τ ∈ B, ∀ y ∈ X, ZFSet.pair i (ZFSet.pair τ y) ∈ F →
    ∃ t ∈ B, t ⊆ y ∧ ZFSet.pair i t ∉ S

private theorem pureFormula_sparse : PureFormula fun (_ : Set ZFSet.{u}) ρ ↦
    Sparse (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) := by
  have h1 : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ ∀ y ∈ ρ 3, ∃ δ ∈ ρ 1, ∀ i ∈ ρ 1,
      (∀ t ∈ ρ 2, t ⊆ y → ZFSet.pair i t ∈ ρ 0) → i ∈ δ :=
    .ball 3 (.bex 2 (.ball 3 ((PureDelta0.ball 5 ((PureDelta0.subset 0 3).imp
      (PureDelta0.pair_mem 1 0 4))).imp (.mem 0 1))))
  have h2 : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ ∃ t ∈ ρ 5, t ⊆ ρ 0 ∧ ZFSet.pair (ρ 2) t ∉ ρ 3 :=
    .bex 5 ((PureDelta0.subset 0 1).and (PureDelta0.pair_mem 3 0 4).not)
  exact h1.toPureFormula.and (CanjarIteration.pure_ball 1 (CanjarIteration.pure_ball 3
    (CanjarIteration.pure_ball 5 ((CanjarIteration.pure_triple 2 1 0 7).imp h2.toPureFormula))))

/-- **A point outside all rows.** Suppose that point-countable families of closed sets omit points
in `M`. In an extension by a poset represented by sets of positive measure let `S` code closed
sets with countable indices such that each point of `M` lies in boundedly many of them. Suppose
further that for each index and each node the model `M` describes, by a relation `F`, a point
above the node outside the set with this index. Then a point of `M` lies in none of the sets. -/
theorem Avoiding.exists_outside {M : CTM.{u}} (ha : Avoiding M.carrier)
    {P : ForcingPoset M.carrier} (m : MeasureRep.{u, v} M.carrier P) {G : Set ZFSet.{u}}
    (hG : IsGeneric P G) {S F : ZFSet.{u}} (hS : S ∈ (M.extend P hG).carrier) (hF : F ∈ M.carrier)
    (hFe : ∀ i ∈ aleph1In M.carrier, ∀ τ ∈ rndBinSeqs.{u}, ∃ y ∈ M.carrier, IsPoint y ∧ τ ⊆ y ∧
      ZFSet.pair i (ZFSet.pair τ y) ∈ F)
    (hb : ∀ y ∈ M.carrier, IsPoint y → ∃ δ ∈ aleph1In M.carrier, ∀ i ∈ aleph1In M.carrier,
      RowBranch S i y → i ∈ δ)
    (hFn : ∀ i ∈ aleph1In M.carrier, ∀ τ ∈ rndBinSeqs.{u}, ∀ y ∈ M.carrier, IsPoint y →
      ZFSet.pair i (ZFSet.pair τ y) ∈ F → ¬RowBranch S i y) :
    ∃ y ∈ M.carrier, IsPoint y ∧ ∀ i ∈ aleph1In M.carrier, ¬RowBranch S i y := by
  let W := aleph1In M.carrier
  have hW : W ∈ M.carrier := aleph1In_mem
  have hB := rndBinSeqs_mem (M := M.carrier)
  have hX := cantorRealsIn_mem (M := M.carrier)
  have hpt {x} : x ∈ cantorRealsIn M.carrier ↔ x ∈ M.carrier ∧ IsPoint x := mem_cantorRealsIn
  have ho := isOrdinal_aleph1In (M := M.carrier)
  let ν : ℕ → ZFSet.{u} := fun
    | 0 => W | 1 => rndBinSeqs | 2 => cantorRealsIn M.carrier | _ => F
  have hν : ∀ i, ν i ∈ M.carrier := by
    rintro (_ | _ | _ | _)
    exacts [hW, hB, hX, hF]
  obtain ⟨p₀, hp₀G, E, hE, hreg, hSE, hforce⟩ := exists_forced_set M P hG (prod_mem hW hB) hS
    pureFormula_sparse hν (by
      refine ⟨fun y hy ↦ hb y (hpt.mp hy).1 (hpt.mp hy).2, fun i hi τ hτ y hy h ↦ ?_⟩
      have := hFn i hi τ hτ y (hpt.mp hy).1 (hpt.mp hy).2 h
      simp only [RowBranch, not_forall, exists_prop] at this
      exact this)
  have hp₀ := hG.subset hp₀G
  have hL := definable_large m hp₀
  have hPP := P.P_mem
  -- The model codes the pairs of an index and a natural number by countable ordinals.
  obtain ⟨κ, hκ, hκf, hκi⟩ : HasInjectionIn M.carrier (ZFSet.prod W ZFSet.omega) W :=
    hasInjectionIn_infinite_ord_prod_omega hW ho omega_subset_aleph1In
  have hκW {z j : ZFSet.{u}} (h : ZFSet.pair z j ∈ κ) : j ∈ W :=
    (ZFSet.pair_mem_prod.mp (hκf.1 h)).2
  let R := ZFSet.pairSep (fun j σ ↦ ∃ i ∈ W, ∃ k ∈ ZFSet.omega, ZFSet.pair (ZFSet.pair i k) j ∈ κ ∧
    ∃ q ∈ P.P, Large m p₀ q k ∧ ∀ t ∈ rndBinSeqs.{u}, t ⊆ σ → Puts E q i t) W rndBinSeqs.{u}
  have hR : R ∈ M.carrier := pairSep_mem (by unfold Puts; zfdef [hL]) hW hB
  have hRi {j σ} : ZFSet.pair j σ ∈ R ↔ j ∈ W ∧ σ ∈ rndBinSeqs.{u} ∧ ∃ i ∈ W, ∃ k ∈ ZFSet.omega,
      ZFSet.pair (ZFSet.pair i k) j ∈ κ ∧ ∃ q ∈ P.P, Large m p₀ q k ∧
        ∀ t ∈ rndBinSeqs.{u}, t ⊆ σ → Puts E q i t := by
    constructor
    · intro h
      obtain ⟨_, hi, _, ht, he, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨hi, ht, h⟩
    · exact fun ⟨hi, ht, h⟩ ↦ ZFSet.mem_pairSep.mpr ⟨j, hi, σ, ht, rfl, h⟩
  have hinj {i k i' k' j} (hi : i ∈ W) (hk : k ∈ ZFSet.omega.{u}) (hi' : i' ∈ W)
      (hk' : k' ∈ ZFSet.omega.{u}) (h : ZFSet.pair (ZFSet.pair i k) j ∈ κ)
      (h' : ZFSet.pair (ZFSet.pair i' k') j ∈ κ) : i = i' ∧ k = k' :=
    ZFSet.pair_inj.mp (hκi _ (ZFSet.pair_mem_prod.mpr ⟨hi, hk⟩) _
      (ZFSet.pair_mem_prod.mpr ⟨hi', hk'⟩) j (hκW h) h h')
  have hclosed {j t s} (hs : s ∈ rndBinSeqs.{u}) (hst : s ⊆ t) (h : ZFSet.pair j t ∈ R) :
      ZFSet.pair j s ∈ R := by
    obtain ⟨hj, -, i, hi, k, hk, hκ, q, hq, hl, h⟩ := hRi.mp h
    exact hRi.mpr ⟨hj, hs, i, hi, k, hk, hκ, q, hq, hl, fun u hu hus ↦
      h u hu fun _ hz ↦ hst (hus hz)⟩
  -- A branch of a row lies in the corresponding set with large measure.
  have hrow {j y} (hy : IsPoint y) (h : RowBranch R j y) : ∃ i ∈ W, ∃ k : ℕ,
      ZFSet.pair (ZFSet.pair i (zfNat k)) j ∈ κ ∧ ∀ n, ∃ q ∈ P.P, Large m p₀ q (zfNat k) ∧
        ∀ t ∈ rndBinSeqs.{u}, t ⊆ ini y n → Puts E q i t := by
    obtain ⟨-, -, i, hi, k, hk, hkj, -⟩ := hRi.mp (h ∅ empty_mem_rndBinSeqs (ZFSet.empty_subset y))
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    refine ⟨i, hi, k, hkj, fun n ↦ ?_⟩
    obtain ⟨h1, h2, -⟩ := ini_spec hy n
    obtain ⟨-, -, i', hi', k', hk', hkj', h⟩ := hRi.mp (h _ h1 h2)
    obtain ⟨rfl, rfl⟩ := hinj hi hk hi' hk' hkj hkj'
    exact h
  have hset {G' : Set ZFSet.{u}} {S' i y : ZFSet.{u}} (hi : i ∈ W)
      (hS' : ∀ z ∈ ZFSet.prod W rndBinSeqs.{u}, z ∈ S' ↔ ∃ p ∈ G', ZFSet.pair p z ∈ E)
      (h : ∀ t ∈ rndBinSeqs.{u}, t ⊆ y → ∃ q ∈ G', Puts E q i t) :
      ∀ t ∈ rndBinSeqs.{u}, t ⊆ y → ZFSet.pair i t ∈ S' := fun t ht hty ↦
    (hS' _ (ZFSet.pair_mem_prod.mpr ⟨hi, ht⟩)).mpr (h t ht hty)
  -- Every point lies in boundedly many rows.
  have hcount : PointCountable M.carrier W R := by
    refine ⟨fun j _ t _ s hs hst h ↦ hclosed hs hst h, fun y hy hyp ↦ ?_⟩
    have hrb := definable_rowBranch hR
    have hstep {δ} (hδ : δ ∈ W) (k : ℕ) : ∃ γ ∈ W, ∀ i ∈ δ, ∀ j ∈ W,
        ZFSet.pair (ZFSet.pair i (zfNat k)) j ∈ κ → j ∈ γ := by
      have hkM : zfNat.{u} k ∈ M.carrier := trans omega_mem (zfNat_mem_omega k)
      obtain ⟨γ, hγ, h⟩ := exists_countable_bound (N := M.carrier) (trans hW hδ)
        (isCountableIn_of_mem_aleph1In hδ)
        (R := fun i j ↦ ZFSet.pair (ZFSet.pair i (zfNat k)) j ∈ κ) (by zfdef) fun i hi ↦ by
          obtain ⟨j, hj, -⟩ := hκf.2 _ (ZFSet.pair_mem_prod.mpr
            ⟨ho.isTransitive _ hδ hi, zfNat_mem_omega k⟩)
          exact ⟨j, hκW hj, hj⟩
      refine ⟨γ, hγ, fun i hi j _ hj ↦ ?_⟩
      obtain ⟨j', hj', h⟩ := h i hi
      exact (isFunction_of_isFunc hκf).2 _ _ _ hj h ▸ hj'
    obtain ⟨γ, hγ, hbd⟩ := exists_countable_bound (N := M.carrier) omega_mem
      (hasInjectionIn_of_subset omega_mem fun _ h ↦ h)
      (R := fun k γ ↦ ∀ i ∈ W, ∀ j ∈ W, ZFSet.pair (ZFSet.pair i k) j ∈ κ → RowBranch R j y →
        j ∈ γ) (by zfdef [hrb]) fun k hk ↦ by
        obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
        by_contra! hno
        have hunb : ∀ δ ∈ W, ∃ i ∈ W, i ∉ δ ∧ ∀ n, ∃ q ∈ P.P, Large m p₀ q (zfNat k) ∧
            ∀ t ∈ rndBinSeqs.{u}, t ⊆ ini y n → Puts E q i t := by
          intro δ hδ
          obtain ⟨γ, hγ, h⟩ := hstep hδ k
          obtain ⟨i, hi, j, hj, hij, hjy, hjγ⟩ := hno γ hγ
          obtain ⟨i', hi', k', hij', h'⟩ := hrow hyp hjy
          obtain ⟨rfl, hkk⟩ := hinj hi hk hi' (zfNat_mem_omega k') hij hij'
          exact ⟨i, hi, fun hiδ ↦ hjγ (h i hiδ j hj hij), hkk ▸ h'⟩
        obtain ⟨G', hG', hpG', h⟩ := exists_generic_of_unbounded m hp₀ hyp hunb
        obtain ⟨S', hS', hsp, -⟩ := hforce G' hG' hpG'
        obtain ⟨δ, hδ, hd⟩ := hsp y (hpt.mpr ⟨hy, hyp⟩)
        obtain ⟨i, hi, hiδ, h⟩ := h δ hδ
        exact hiδ (hd i hi (hset hi hS' h))
    obtain ⟨e, he, hef, -, -, hes⟩ := CreatureQSet.exists_enumeration
      (isLimitOrdinal_aleph1In.2.2 γ hγ) (ZFSet.mem_insert γ γ)
    have hsub : insert γ γ ⊆ W := ho.isTransitive _ (isLimitOrdinal_aleph1In.2.2 γ hγ)
    refine ⟨e, he, ⟨fun z hz ↦ ?_, hef.2⟩, fun j hj hjy ↦ ?_⟩
    · obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hef.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨ha, hsub hb⟩
    · obtain ⟨i, hi, k, hij, -⟩ := hrow hyp hjy
      obtain ⟨γ', hγ', h⟩ := hbd _ (zfNat_mem_omega k)
      have hjγ := (ho.mem hγ).isTransitive _ hγ' (h i hi j hj hij hjy)
      obtain ⟨n, hn⟩ := hes j (ZFSet.mem_insert_of_mem _ hjγ)
      exact ⟨_, zfNat_mem_omega n, hn ▸ pair_apply_mem (isFunction_of_isFunc hef)
        ((dom_eq_of_isFunc hef).symm ▸ zfNat_mem_omega n)⟩
  -- No row contains a cone.
  have hthin : IsThin M.carrier W R rndBinSeqs.{u} := by
    refine ⟨rndBinSeqs_isSacksTree, fun j hj τ hτ ↦ ?_⟩
    by_contra! hall
    obtain ⟨-, -, i, hi, k, hk, hij, -⟩ := hRi.mp (hall τ hτ fun _ h ↦ h)
    obtain ⟨y, hy, hyp, hτy, hyF⟩ := hFe i hi τ hτ
    have hyR : RowBranch R j y := fun t ht hty ↦ by
      rcases node_comparable (isFunction_of_isFunc hyp) ht hτ hty hτy with h | h
      · exact hclosed ht h (hall τ hτ fun _ h ↦ h)
      · exact hall t ht h
    obtain ⟨i', hi', k', hij', h⟩ := hrow hyp hyR
    obtain ⟨rfl, -⟩ := hinj hi hk hi' (zfNat_mem_omega k') hij hij'
    obtain ⟨G', hG', hpG', h⟩ := exists_generic_of_row m hp₀ hyp h
    obtain ⟨S', hS', -, hsp⟩ := hforce G' hG' hpG'
    obtain ⟨t, ht, hty, hn⟩ := hsp i hi τ hτ y (hpt.mpr ⟨hy, hyp⟩) hyF
    exact hn (hset hi hS' h t ht hty)
  obtain ⟨y, hy, hyp, hyn⟩ := ha R hR hcount ⟨_, hthin⟩
  refine ⟨y, hy, hyp, fun i hi hiy ↦ ?_⟩
  -- Some condition of the generic filter puts all initial segments of `y` in the row.
  have hle := definable_le P
  have hiM := trans hW hi
  obtain ⟨r, hr, hrd, hrp⟩ := hG.meets_definable_denseBelow hp₀G
    (Q := fun r ↦ (∀ t ∈ rndBinSeqs.{u}, t ⊆ y → Puts E r i t) ∨
      ∃ t ∈ rndBinSeqs.{u}, t ⊆ y ∧ ∀ q ∈ P.P, P.Le q r → ¬Puts E q i t)
    (by unfold Puts; zfdef [hle]) fun r hr _ ↦ by
      by_cases h : ∀ t ∈ rndBinSeqs.{u}, t ⊆ y → Puts E r i t
      · exact ⟨r, hr, .refl hr, .inl h⟩
      · push Not at h
        obtain ⟨t, ht, hty, h⟩ := h
        by_contra! hno
        refine h ((hreg _).up r hr fun q hqr ↦ ?_)
        by_contra! hq
        exact (hno q hqr.mem_left hqr).2 t ht hty |>.elim fun s hs ↦ hq s hs.2.1 hs.2.2
  have hr' := hrd.resolve_right fun ⟨t, ht, hty, h⟩ ↦ by
    obtain ⟨p, hpG, hpt⟩ := (hSE _ (ZFSet.pair_mem_prod.mpr ⟨hi, ht⟩)).mp (hiy t ht hty)
    obtain ⟨q, hq, hqr, hqp⟩ := hG.directed hr hpG
    exact h q hqr.mem_left hqr ((hreg _).down _ _ hqp hpt)
  obtain ⟨k, hk⟩ := exists_nat_ge (m.μ.real (m.c p₀) / m.μ.real (m.c r))
  rw [div_le_iff₀ (m.pos r (hG.subset hr))] at hk
  obtain ⟨j, hj, -⟩ := hκf.2 _ (ZFSet.pair_mem_prod.mpr ⟨hi, zfNat_mem_omega k⟩)
  exact hyn j (hκW hj) fun t ht hty ↦ hRi.mpr ⟨hκW hj, ht, i, hi, _, zfNat_mem_omega k, hj, r,
    hG.subset hr, ⟨hrp, k, rfl, hk⟩, fun s hs hst ↦ hr' s hs fun _ hz ↦ hty (hst hz)⟩

end TopologyByExample.Forcing.PartitionForcing
