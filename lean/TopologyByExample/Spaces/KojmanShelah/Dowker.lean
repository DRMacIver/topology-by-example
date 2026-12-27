/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RudinPart03
public import TopologyByExample.Spaces.KojmanShelah.Ambient
import TopologyByExample.Theorems.Collectionwise

/-!
# Closedness and the Dowker property

For a missing limit, choose the least recurrent coordinate cofinality. Build an increasing
chain of representatives of that length, cofinal in every coordinate of that class on
a common tail. Its supremum is again a representative, but agrees with the missing
limit on arbitrarily late retained coordinates. This contradicts strict domination.

The space inherits collectionwise normality from Rudin's space. For the obstruction
to countable paracompactness, pull each open enlargement of a closed tail back under
the coordinate reset, adjoining the complement of the closed representative subspace.
This gives an open set in Rudin's space containing an entire stratum. Rudin's cone
lemma and the cofinality of realized representatives give the required intersection.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

/-! ## Approximating a putative missing limit -/

open Cardinal Filter Set
open scoped Ordinal

namespace TopologyByExample.KojmanShelah.Scale

open RudinDowker

variable {s : Scale} {t : Space}

private theorem in_box (ht : t ∈ closure s.hull) (l : Ambient) (hl : ∀ n, l n < t.coord n) :
    ∃ y ∈ s.hull, y ∈ box l t.coord := by
  obtain ⟨y, hy, hy'⟩ := mem_closure_iff.1 ht (box l t.coord)
    (isOpen_box _ _) (fun n ↦ ⟨hl n, le_rfl⟩)
  exact ⟨y, hy', hy⟩

/-- A representative below a missing limit is eventually strictly below it.
A box forces every representative in it above the original rank. -/
public theorem strict_below (ht : t ∈ closure s.hull) (hout : t ∉ s.hull)
    {y : Space} (hy : y ∈ s.hull) (hle : ∀ n, y.coord n ≤ t.coord n) :
    ∀ᶠ n in s.D.tail, y.coord n < t.coord n := by
  classical
  have hlt : ∃ᶠ n in s.D.tail, y.coord n < t.coord n := by
    by_contra h
    rw [not_frequently] at h
    obtain ⟨α, hα⟩ := hy
    apply hout
    refine ⟨α, ?_⟩
    filter_upwards [hα, h] with n he hn
    exact (congrArg ordinal ((not_lt.1 hn).antisymm (hle n))).trans he
  let l : Ambient := fun n ↦ if y.coord n < t.coord n then y.coord n else zero n
  have hl (n : ℕ) : l n < t.coord n := by
    dsimp only [l]
    split
    · assumption
    · exact zero_lt_coord t n
  obtain ⟨z, hz, hz'⟩ := in_box ht l hl
  have hf : ∃ᶠ n in s.D.tail, values y n < values z n := by
    apply hlt.mono
    intro n hn
    apply ordinal_lt_ordinal.2
    simpa only [l, ite_eq_left hn] using (hz' n).1
  have h := Member.lt (s := s) (x := values y) (y := values z) hy hz hf
  filter_upwards [h] with n hn
  exact (ordinal_lt_ordinal.1 hn).trans_le (hz' n).2

/-- Every lower box admits a representative strictly below `t` on the selected
indices from `N` onwards. -/
@[expose] public def Approximates (s : Scale) (t : Space) (N : ℕ) : Prop :=
  ∀ l : Ambient, (∀ n, l n < t.coord n) →
    ∃ y ∈ s.hull, y ∈ box l t.coord ∧
      ∀ n, N ≤ n → n ∈ s.D.support → y.coord n < t.coord n

/-- A single cutoff suffices for all lower boxes. -/
public theorem exists_approximation (ht : t ∈ closure s.hull) (hout : t ∉ s.hull) :
    ∃ N, s.Approximates t N := by
  classical
  by_contra h
  unfold Approximates at h
  push Not at h
  choose l hl hbad using h
  obtain ⟨u, hu, hlu⟩ := exists_upper_bound_below t l hl
  obtain ⟨y, hy, hy'⟩ := in_box ht u hu
  obtain ⟨N, hN⟩ := Coordinates.eventually_tail.1
    (strict_below ht hout hy (fun n ↦ (hy' n).2))
  obtain ⟨n, hn, hs, hge⟩ := hbad N y hy
    (fun n ↦ ⟨(hlu N n).trans_lt (hy' n).1, (hy' n).2⟩)
  exact (hN n hn hs).not_ge hge

/-- Weakening the cutoff preserves the approximation property. -/
public theorem Approximates.mono {M N : ℕ} (h : s.Approximates t M) (hmn : M ≤ N) :
    s.Approximates t N := by
  intro l hl
  obtain ⟨y, hy, hyl, hy'⟩ := h l hl
  exact ⟨y, hy, hyl, fun n hn ↦ hy' n (hmn.trans hn)⟩

/-- The least recurrent cofinality class occurs on arbitrarily late selected indices,
and is a lower bound for all sufficiently late selected cofinalities. -/
public theorem least_recurrent (D : Coordinates) (t : Space) :
    ∃ m : ℕ, (∀ᶠ n in D.tail, ℵ_ (m + 1 : Ordinal) ≤ (values t n).cof) ∧
      ∃ᶠ n in D.tail, (values t n).cof = ℵ_ (m + 1 : Ordinal) := by
  classical
  let P (m : ℕ) := ∃ᶠ n in D.tail, (values t n).cof ≤ ℵ_ (m + 1 : Ordinal)
  have hex : ∃ m, P m := by
    obtain ⟨i, hi⟩ := t.cofinalities
    refine ⟨i, Eventually.frequently (Eventually.of_forall (fun n ↦ ?_))⟩
    exact (hi n).2.le.trans (aleph.monotone (le_of_lt (lt_add_one _)))
  let m := Nat.find hex
  have hlow : ∀ᶠ n in D.tail, ℵ_ (m + 1 : Ordinal) ≤ (values t n).cof := by
    by_cases hz : m = 0
    · rw [hz, Nat.cast_zero, zero_add]
      exact Eventually.of_forall fun n ↦ aleph_one_le_iff.2 (uncountable_cofinality t n)
    · have h := Nat.find_min hex (show m - 1 < m by omega)
      unfold P at h
      rw [not_frequently] at h
      filter_upwards [h] with n hn
      have hlt := Order.succ_le_of_lt (not_le.1 hn)
      rw [succ_aleph, ← Nat.cast_succ, show (m - 1).succ = m by omega] at hlt
      exact hlt
  have hP : P m := Nat.find_spec hex
  exact ⟨m, hlow, (hP.and_eventually hlow).mono fun _ h ↦ h.1.antisymm h.2⟩

end TopologyByExample.KojmanShelah.Scale

/-! ## Closedness -/

open Cardinal Filter Set
open scoped Ordinal

namespace TopologyByExample.KojmanShelah.Scale

open RudinDowker

variable {s : Scale} {t : Space} {m N : ℕ}

private theorem approximation_chain (h : s.Approximates t N)
    (hcof : ∀ n, N ≤ n → n ∈ s.D.support → ℵ_ (m + 1 : Ordinal) ≤ (values t n).cof)
    (u : ℕ → Level m → Ordinal.{0}) (hu : ∀ n i, u n i < values t n) :
    ∃ c : Level m → Space, (∀ i, c i ∈ s.hull) ∧
      (∀ i n, N ≤ n → n ∈ s.D.support → u n i < values (c i) n ∧
        values (c i) n < values t n) ∧
      (∀ i j, i < j → ∀ n, N ≤ n → n ∈ s.D.support → values (c i) n < values (c j) n) := by
  classical
  let S := {y : Space // y ∈ s.hull ∧
    ∀ n, N ≤ n → n ∈ s.D.support → values y n < values t n}
  have stage (i : Level m) (p : ∀ j, j < i → S) :
      ∃ y : S, (∀ n, N ≤ n → n ∈ s.D.support → u n i < values y.val n) ∧
        ∀ j (hj : j < i) n, N ≤ n → n ∈ s.D.support →
          values (p j hj).val n < values y.val n := by
    let g (j : Iio i) (n : ℕ) := values (p j.val j.property).val n
    let v (n : ℕ) := max (u n i) (⨆ j, g j n)
    have hv (n : ℕ) (hn : N ≤ n) (hs : n ∈ s.D.support) : v n < values t n :=
      max_lt (hu n i) (Ordinal.iSup_lt_of_lt_cof
        ((mk_initial_lt i).trans_le (hcof n hn hs))
        (fun j ↦ (p j.val j.property).property.2 n hn hs))
    let l : Ambient := fun n ↦ if hn : N ≤ n ∧ n ∈ s.D.support then
      coordinate n (v n) ((hv n hn.1 hn.2).le.trans (ordinal_le _)) else zero n
    have hl (n : ℕ) : l n < t.coord n := by
      by_cases hn : N ≤ n ∧ n ∈ s.D.support
      · apply ordinal_lt_ordinal.1
        simpa only [values, l, dite_eq_left hn, ordinal_coordinate] using hv n hn.1 hn.2
      · simpa only [l, dite_eq_right hn] using zero_lt_coord t n
    obtain ⟨y, hy, hly, hyt⟩ := h l hl
    have hy' (n : ℕ) (hn : N ≤ n) (hs : n ∈ s.D.support) : v n < values y n := by
      simpa only [values, l, dite_eq_left (And.intro hn hs), ordinal_coordinate] using
        ordinal_lt_ordinal.2 (hly n).1
    refine ⟨⟨y, hy, fun n hn hs ↦ ordinal_lt_ordinal.2 (hyt n hn hs)⟩,
      fun n hn hs ↦ (le_max_left _ _).trans_lt (hy' n hn hs), fun j hj n hn hs ↦ ?_⟩
    exact (Ordinal.le_iSup (fun k ↦ g k n) ⟨j, hj⟩).trans_lt
      ((le_max_right _ _).trans_lt (hy' n hn hs))
  let c : Level m → S := wellFounded_lt.fix fun i p ↦ (stage i p).choose
  have hc (i : Level m) :
      (∀ n, N ≤ n → n ∈ s.D.support → u n i < values (c i).val n) ∧
        ∀ j, j < i → ∀ n, N ≤ n → n ∈ s.D.support → values (c j).val n < values (c i).val n := by
    have he : c i = (stage i (fun j _ ↦ c j)).choose := by
      dsimp only [c]
      rw [WellFounded.fix_eq]
    rw [he]
    exact (stage i (fun j _ ↦ c j)).choose_spec
  exact ⟨fun i ↦ (c i).val, fun i ↦ (c i).property.1,
    fun i n hn hs ↦ ⟨(hc i).1 n hn hs, (c i).property.2 n hn hs⟩,
    fun i j hij ↦ (hc j).2 i hij⟩

/-- Take the pointwise supremum on the chosen tail, using `t` elsewhere. -/
private theorem representative_sup (hN : m < N) (c : Level m → Space)
    (hc : ∀ i, c i ∈ s.hull)
    (hct : ∀ i n, N ≤ n → n ∈ s.D.support → values (c i) n < values t n)
    (hinc : ∀ i j, i < j → ∀ n, N ≤ n → n ∈ s.D.support → values (c i) n < values (c j) n) :
    ∃ y ∈ s.hull, (∀ n, y.coord n ≤ t.coord n) ∧
      ∀ n, N ≤ n → n ∈ s.D.support → values y n = ⨆ i, values (c i) n := by
  classical
  let P (n : ℕ) := N ≤ n ∧ n ∈ s.D.support
  let v (n : ℕ) := if P n then ⨆ i, values (c i) n else 0
  have hv (n : ℕ) (hn : P n) : v n = ⨆ i, values (c i) n := ite_eq_left hn
  have hprod : InProduct v := by
    intro n
    by_cases hn : P n
    · rw [hv n hn]
      apply Ordinal.iSup_lt_of_lt_cof
      · rw [mk_level, endpoint, cof_omega_add_one]
        exact aleph.strictMono (by exact_mod_cast Nat.add_lt_add_right (hN.trans_le hn.1) 1)
      · exact fun i ↦ (hct i n hn.1 hn.2).trans_le (ordinal_le _)
    · simp only [v, ite_eq_right hn]
      exact Ordinal.omega_pos _
  obtain ⟨α, hα⟩ := member_of_iSup (s := s) (fun i ↦ values (c i)) hc hinc hprod
    (fun n hn hs ↦ hv n ⟨hn, hs⟩)
  let f : Ambient := fun n ↦ if P n then coordinate n (v n) (hprod n).le else t.coord n
  have he (n : ℕ) (hn : P n) : ordinal (f n) = v n := by
    simp only [f, ite_eq_left hn]
    exact ordinal_coordinate n (v n) (hprod n).le
  have hf : ∃ a : ℕ, ∀ n, ℵ₀ < (ordinal (f n)).cof ∧ (ordinal (f n)).cof < ℵ_ (a : Ordinal) := by
    obtain ⟨a, ha⟩ := t.cofinalities
    refine ⟨max a (m + 2), fun n ↦ ?_⟩
    by_cases hn : P n
    · have hmono : StrictMono (fun i ↦ values (c i) n) :=
        fun i j hij ↦ hinc i j hij n hn.1 hn.2
      rw [he n hn, hv n hn, Ordinal.cof_iSup hmono, cof_level]
      exact ⟨aleph0_lt_aleph.2 (zero_le.trans_lt (lt_add_one _)),
        aleph.strictMono (by exact_mod_cast (show m + 1 < max a (m + 2) by omega))⟩
    · simp only [f, ite_eq_right hn]
      exact ⟨(ha n).1, (ha n).2.trans_le (aleph.monotone (by exact_mod_cast le_max_left a _))⟩
  let y : Space := ⟨f, hf⟩
  refine ⟨y, ⟨α, ?_⟩, fun n ↦ ?_, fun n hn hs ↦ (he n ⟨hn, hs⟩).trans (hv n ⟨hn, hs⟩)⟩
  · have hp : ∀ᶠ n in s.D.tail, P n := Coordinates.eventually_tail.2 ⟨N, fun _ h hs ↦ ⟨h, hs⟩⟩
    filter_upwards [hp, hα] with n hn hα'
    exact (he n hn).trans hα'
  · change f n ≤ t.coord n
    by_cases hn : P n
    · rw [← ordinal_le_ordinal, he n hn, hv n hn]
      exact ciSup_le fun i ↦ (hct i n hn.1 hn.2).le
    · simp only [f, ite_eq_right hn, le_refl]

/-- Representatives form a closed subspace of Rudin's space. -/
public theorem isClosed_hull (s : Scale) : IsClosed s.hull := by
  classical
  apply isClosed_of_closure_subset
  intro t ht
  by_contra hout
  obtain ⟨M, hM⟩ := exists_approximation ht hout
  obtain ⟨m, hlow, hfreq⟩ := least_recurrent s.D t
  obtain ⟨L, hL⟩ := Coordinates.eventually_tail.1 hlow
  let N := max (m + 1) (max M L)
  have hu (n : ℕ) : ∃ u : Level m → Ordinal.{0}, (∀ i, u i < values t n) ∧
      ((values t n).cof = ℵ_ (m + 1 : Ordinal) → ∀ b < values t n, ∃ i, b < u i) := by
    by_cases h : (values t n).cof = ℵ_ (m + 1 : Ordinal)
    · obtain ⟨u, _, hu, hu'⟩ := exists_cofinal_index_map h
      exact ⟨u, hu, fun _ ↦ hu'⟩
    · have hz : 0 < values t n := by
        simpa only [values, zero, ordinal_coordinate] using ordinal_lt_ordinal.2 (zero_lt_coord t n)
      exact ⟨fun _ ↦ 0, fun _ ↦ hz, fun h' ↦ (h h').elim⟩
  choose u hu using hu
  obtain ⟨c, hc, hct, hinc⟩ := approximation_chain (hM.mono (show M ≤ N by unfold N; omega))
    (fun n hn ↦ hL n (by unfold N at hn; omega)) u (fun n ↦ (hu n).1)
  obtain ⟨y, hy, hyt, he⟩ := representative_sup (show m < N by unfold N; omega) c hc
    (fun i n hn hs ↦ (hct i n hn hs).2) hinc
  have hp : ∀ᶠ n in s.D.tail, N ≤ n ∧ n ∈ s.D.support :=
    Coordinates.eventually_tail.2 ⟨N, fun _ h hs ↦ ⟨h, hs⟩⟩
  obtain ⟨n, hn, hlt, hN, hs⟩ :=
    (hfreq.and_eventually ((strict_below ht hout hy hyt).and hp)).exists
  obtain ⟨i, hi⟩ := (hu n).2 hn (values y n) (ordinal_lt_ordinal.2 hlt)
  rw [he n hN hs] at hi
  exact hi.not_ge (((hct i n hN hs).1.le).trans
    (Ordinal.le_iSup (fun j ↦ values (c j) n) i))

/-- The Kojman–Shelah space is closed in Rudin's space. -/
public theorem isClosed_carrier (s : Scale) : IsClosed s.carrier := by
  rw [carrier_eq]
  exact s.isClosed_hull.inter (isClosed_eq s.continuous_reset continuous_id)

end TopologyByExample.KojmanShelah.Scale

/-! ## The Dowker property -/

open Cardinal Filter Set Topology

namespace TopologyByExample.KojmanShelah.Scale

open RudinDowker

variable (s : Scale)

public instance : NormalSpace s.Point :=
  s.isClosed_carrier.isClosedEmbedding_subtypeVal.normalSpace

public instance : CollectionwiseNormalSpace s.Point :=
  collectionwise_of_closedEmbedding s.isClosed_carrier.isClosedEmbedding_subtypeVal

/-- Closed tails in the subspace. -/
@[expose] public def tailSet (n : ℕ) : Set s.Point := Subtype.val ⁻¹' closedTail n

/-- Each tail is closed in the subspace. -/
public theorem isClosed_tailSet (n : ℕ) : IsClosed (s.tailSet n) :=
  (isClosed_closedTail n).preimage continuous_subtypeVal

/-- The tails decrease with their indices. -/
public theorem tailSet_antitone : Antitone s.tailSet :=
  fun _ _ h ↦ preimage_mono (closedTail_antitone h)

/-- The tails have empty intersection. -/
public theorem iInter_tailSet : ⋂ n, s.tailSet n = ∅ := by
  unfold tailSet
  rw [← preimage_iInter, iInter_closedTail, preimage_empty]

private theorem cone (n : ℕ) {U : Set s.Point} (hU : IsOpen U) (h : s.tailSet n ⊆ U) :
    ∃ f ∈ stratum 1, ∀ y ∈ stratum 1, TailLT 1 f.coord y.coord →
      ∀ hy : y ∈ s.hull, (⟨s.reset y, s.reset_mem hy⟩ : s.Point) ∈ U := by
  obtain ⟨V, hV, hVU⟩ := isOpen_induced_iff.1 hU
  let W := s.hullᶜ ∪ s.reset ⁻¹' V
  have hW : IsOpen W := s.isClosed_hull.isOpen_compl.union (hV.preimage s.continuous_reset)
  obtain ⟨m, hm, hnm⟩ := s.D.unbounded n
  have hstr : stratum (m + 1) ⊆ W := by
    intro y hy
    by_cases hrep : y ∈ s.hull
    · right
      have ht : (⟨s.reset y, s.reset_mem hrep⟩ : s.Point) ∈ s.tailSet n :=
        ⟨m, hnm, (s.reset_keep y hm).trans (hy.1 m (Nat.lt_succ_self m))⟩
      have hv := h ht
      rw [← hVU] at hv
      exact hv
    · exact Or.inl hrep
  obtain ⟨x, hx⟩ := stratum_nonempty (Nat.succ_pos m)
  obtain ⟨f, hf, hcone⟩ := exists_cone_at_one hW m ⟨x, hx, fun y hy _ ↦ hstr hy⟩
  refine ⟨f, hf, fun y hy hfy hrep ↦ ?_⟩
  rw [← hVU]
  exact (hcone y hy hfy).resolve_left (fun hn ↦ hn hrep)

/-- Every sequence of open enlargements of the decreasing tails has nonempty
intersection, even before taking closures. -/
public theorem iInter_open_tailSet_nonempty (U : ℕ → Set s.Point)
    (hU : ∀ n, IsOpen (U n)) (h : ∀ n, s.tailSet n ⊆ U n) : (⋂ n, U n).Nonempty := by
  choose f hf hc using fun n ↦ s.cone n (hU n) (h n)
  obtain ⟨x, hx, hfx⟩ := exists_stratum_above (n := 1) le_rfl
    (ι := ℕ) (by simp) (fun i ↦ values (f i)) (by
      intro i k hk
      simpa only [values, top, ordinal_coordinate] using ordinal_lt_ordinal.2 ((hf i).2 k hk))
  obtain ⟨y, hy, hy', hxy⟩ := s.exists_hull_above (values x) (by
    intro k hk
    simpa only [values, endpoint, top, ordinal_coordinate] using ordinal_lt_ordinal.2 (hx.2 k hk))
  refine ⟨⟨s.reset y, s.reset_mem hy⟩, mem_iInter.2 fun n ↦ hc n y hy' ?_ hy⟩
  intro k hk
  exact ordinal_lt_ordinal.1 ((hfx n k hk).trans (hxy k hk))

/-- The Kojman–Shelah subspace fails countable paracompactness. -/
public theorem not_countablyParacompactSpace : ¬CountablyParacompactSpace s.Point := by
  intro h
  obtain ⟨U, hU, hsub, _, hcl⟩ :=
    CountablyParacompactSpace.exists_open_iInter_closure_eq_empty
      s.isClosed_tailSet s.tailSet_antitone s.iInter_tailSet
  obtain ⟨x, hx⟩ := s.iInter_open_tailSet_nonempty U hU hsub
  have hxcl : x ∈ ⋂ n, closure (U n) := mem_iInter.2 fun n ↦ subset_closure (mem_iInter.1 hx n)
  exact (show x ∉ ⋂ n, closure (U n) by rw [hcl]; exact notMem_empty _) hxcl

/-- The product of the space with a closed interval is not normal. -/
public theorem not_normalSpace_prod_unitInterval : ¬NormalSpace (s.Point × unitInterval) :=
  TopologyByExample.not_normalSpace_prod_unitInterval_of_not_countablyParacompactSpace
    s.not_countablyParacompactSpace

end TopologyByExample.KojmanShelah.Scale
