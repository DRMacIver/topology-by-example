/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Spaces.KojmanShelah.Ambient
import TopologyByExample.Cardinals.Inequalities
import TopologyByExample.Spaces.RudinPart02

/-!
# Cardinal invariants of the Kojman–Shelah space

The character bound uses a finite tuple of cofinal indices at each point. In the
other direction the points attaining an endpoint require large witnesses to closure.
The character and tightness are both `ℵ_ω`.

Initial segments of the rank order give a cover without a small subcover. Disjoint
intervals of ranks can be chosen successively so that each contains all the ranks
of some nonempty open set. The Lindelöf degree, cellularity, density and weight
are consequently all `ℵ_(ω+1)`.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

/-! ## Character and tightness -/

open Cardinal Filter Set
open scoped Ordinal

namespace TopologyByExample.KojmanShelah.Scale

open RudinDowker Cardinals

variable (s : Scale)

private theorem character_upper : character s.Point ≤ mu := by
  classical
  rw [mu, character_le_iff (aleph0_le_aleph _)]
  intro x
  let t := x.val.coord
  obtain ⟨m, hm⟩ := x.val.cofinalities
  have ht (k : ℕ) : ℵ₀ < (ordinal (t k)).cof := (hm k).1
  have hl (k : ℕ) : LowCofinality m t k :=
    (hm k).2.le.trans (aleph.monotone (lt_add_one _).le)
  let i (k : ℕ) := cofinalityClass m t ht k (hl k)
  let u (r : CofinalityTuple m) (k : ℕ) := coordinateSequence t k (i k).val (r (i k))
  have hu (r : CofinalityTuple m) (k : ℕ) : u r k < ordinal (t k) :=
    coordinateSequence_lt _ _ _ (cofinalityClass_spec m t ht k (hl k)) _
  let l (r : CofinalityTuple m) : Ambient :=
    fun k ↦ coordinate k (u r k) ((hu r k).le.trans (ordinal_le _))
  have he (r : CofinalityTuple m) (k : ℕ) : ordinal (l r k) = u r k :=
    ordinal_coordinate _ _ _
  let B (r : CofinalityTuple m) : Set s.Point := Subtype.val ⁻¹' box (l r) t
  refine ⟨range B, ?_, ?_, mk_range_le.trans
    ((cardinal_cofinalityTuple_le m).trans (aleph_lt_mu m).le)⟩
  · rintro _ ⟨r, rfl⟩
    refine ⟨(isOpen_box _ _).preimage continuous_subtypeVal, fun k ↦ ⟨?_, le_rfl⟩⟩
    exact ordinal_lt_ordinal.1 ((he r k).trans_lt (hu r k))
  · intro U hU hx
    obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.1 hU
    obtain ⟨a, ha, haV⟩ := exists_box_self_subset hV hx
    obtain ⟨r, hr⟩ := exists_cofinalityTuple_above m t a ht (fun k ↦ (ha k).1)
    refine ⟨B r, mem_range_self _, fun y hy ↦ haV (fun k ↦ ⟨?_, (hy k).2⟩)⟩
    have hlt : ordinal (a k) < u r k := hr k (hl k)
    exact (ordinal_lt_ordinal.1 (hlt.trans_eq (he r k).symm)).trans (hy k).1

/-- A single retained coordinate can be replaced by any admissible coordinate. -/
public theorem replace_mem (x : s.Point) {n : ℕ} (hn : n ∈ s.D.support)
    (a : Coordinate n) (ha : ℵ₀ < (ordinal a).cof) :
    replaceCoordinate x.val n a ha ∈ s.carrier := by
  obtain ⟨α, hα⟩ := x.property.1
  refine ⟨⟨α, ?_⟩, fun k hk ↦ ?_⟩
  · filter_upwards [hα, s.D.eventually_of_atTop (eventually_gt_atTop n)] with k he hk
    simpa only [values, replaceCoordinate, Function.update_of_ne hk.ne'] using he
  · have hkn : k ≠ n := by rintro rfl; exact hk hn
    simpa only [replaceCoordinate, Function.update_of_ne hkn] using x.property.2 k hk

/-- Each small set of lower bounds has an admissible strict upper bound
below the endpoint. -/
public theorem exists_coordinate_above {n : ℕ} (hn : n ∈ s.D.support)
    {ι : Type} (hi : #ι < ℵ_ (n + 1 : Ordinal))
    (u : ι → Coordinate n) (hu : ∀ i, u i < top n) :
    ∃ b : Coordinate n, ℵ₀ < (ordinal b).cof ∧ b < top n ∧ ∀ i, u i < b := by
  let a := ⨆ i, ordinal (u i)
  have hlt : a < endpoint n := by
    apply Ordinal.iSup_lt_of_lt_cof
    · simpa only [endpoint, cof_omega_add_one] using hi
    · intro i
      simpa only [endpoint, top, ordinal_coordinate] using ordinal_lt_ordinal.2 (hu i)
  have hb : a + ω₁ < endpoint n := by
    apply Ordinal.isPrincipal_add_omega _ hlt
    apply Ordinal.omega_strictMono
    have hp := s.D.pos n hn
    exact_mod_cast (show 1 < n + 1 by omega)
  let b := coordinate n (a + ω₁) hb.le
  have he : ordinal b = a + ω₁ := ordinal_coordinate _ _ _
  have hbn : b < top n := by
    rw [← ordinal_lt_ordinal, he, top, ordinal_coordinate]
    exact hb
  have hcof : ℵ₀ < (ordinal b).cof := by
    rw [he, Ordinal.cof_add _ (Ordinal.omega_pos _).ne', cof_omega_one]
    exact aleph0_lt_aleph_one
  exact ⟨b, hcof, hbn, fun i ↦ ordinal_lt_ordinal.1
    (((Ordinal.le_iSup (fun j ↦ ordinal (u j)) i).trans_lt
      (lt_add_of_pos_right a (Ordinal.omega_pos _))).trans_eq he.symm)⟩

/-- Each endpoint belongs to the closure of the points below it. -/
public theorem endpoint_closure {n : ℕ} (hn : n ∈ s.D.support)
    (x : s.Point) (hx : x.val.coord n = top n) :
    x ∈ closure {y : s.Point | y.val.coord n < top n} := by
  rw [mem_closure_iff]
  intro U hU hxU
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.1 hU
  obtain ⟨l, hl, hlV⟩ := exists_box_self_subset hV hxU
  obtain ⟨b, hcof, hbn, hb⟩ := s.exists_coordinate_above hn
    (show #Unit < ℵ_ (n + 1 : Ordinal) by
      rw [mk_unit]
      exact one_lt_aleph0.trans_le (aleph0_le_aleph _))
    (fun _ ↦ l n) (fun _ ↦ (hl n).1.trans_eq hx)
  let y : s.Point := ⟨_, s.replace_mem x hn b hcof⟩
  have hy : y.val.coord n = b := Function.update_self _ _ _
  refine ⟨y, hlV (fun k ↦ ?_), hy.trans_lt hbn⟩
  by_cases hk : k = n
  · subst k
    change l n < y.val.coord n ∧ y.val.coord n ≤ x.val.coord n
    rw [hy, hx]
    exact ⟨hb (), hbn.le⟩
  · simpa only [y, replaceCoordinate, Function.update_of_ne hk] using hl k

/-- Each retained coordinate can attain its endpoint. -/
public theorem exists_endpoint {n : ℕ} (hn : n ∈ s.D.support) :
    ∃ x : s.Point, x.val.coord n = top n := by
  classical
  have hcof : ℵ₀ < (ordinal (top n)).cof := by
    rw [cof_top, aleph0_lt_aleph]
    exact zero_le.trans_lt (lt_add_one _)
  let x : s.Point := ⟨_, s.replace_mem (Classical.arbitrary _) hn (top n) hcof⟩
  have hx : x.val.coord n = top n := Function.update_self _ _ _
  exact ⟨x, hx⟩

/-- A point at the endpoint avoids the closure of any small set below it. -/
public theorem notMem_closure_small {n : ℕ} (hn : n ∈ s.D.support)
    (x : s.Point) (hx : x.val.coord n = top n) {B : Set s.Point}
    (hB : B ⊆ {y | y.val.coord n < top n}) (hcard : #B < ℵ_ (n + 1 : Ordinal)) :
    x ∉ closure B := by
  obtain ⟨a, _, ha, hu⟩ := s.exists_coordinate_above hn hcard
    (fun y : B ↦ y.val.val.coord n) fun y ↦ hB y.property
  let l := Function.update zero n a
  have he : l n = a := Function.update_self _ _ _
  have hxl : x.val ∈ box l x.val.coord := by
    intro k
    refine ⟨?_, le_rfl⟩
    by_cases hk : k = n
    · subst k
      rwa [he, hx]
    · simpa only [l, Function.update_of_ne hk] using zero_lt_coord x.val k
  intro hxB
  obtain ⟨y, hy, hyB⟩ := mem_closure_iff.1 hxB (Subtype.val ⁻¹' box l x.val.coord)
    ((isOpen_box _ _).preimage continuous_subtypeVal) hxl
  exact (hu ⟨y, hyB⟩).not_ge (he.symm.trans_le (hy n).1.le)

private theorem tightness_coordinate {n : ℕ} (hn : n ∈ s.D.support) :
    ℵ_ (n + 1 : Ordinal) ≤ tightness s.Point := by
  by_contra! h
  obtain ⟨x, hx⟩ := s.exists_endpoint hn
  obtain ⟨B, hB, hcard, hxB⟩ :=
    (tightness_le_iff (aleph0_le_tightness s.Point)).1 le_rfl _ _ (s.endpoint_closure hn x hx)
  exact s.notMem_closure_small hn x hx hB (hcard.trans_lt h) hxB

/-- The retained coordinate cardinals are cofinal in the first singular cardinal. -/
public theorem mu_le_of_coordinates {κ : Cardinal.{0}}
    (hle : ∀ n ∈ s.D.support, ℵ_ (n + 1 : Ordinal) ≤ κ) : mu ≤ κ := by
  by_contra! h
  obtain ⟨o, ho, hlt⟩ := (isNormal_aleph.lt_iff_exists_lt Ordinal.isSuccLimit_omega0).1 h
  obtain ⟨k, rfl⟩ := Ordinal.lt_omega0.1 ho
  obtain ⟨n, hn, hkn⟩ := s.D.unbounded k
  exact hlt.not_ge ((aleph.monotone (by exact_mod_cast hkn.trans (Nat.le_succ n))).trans
    (hle n hn))

/-- The tightness of the scale subspace is the first singular cardinal. -/
public theorem tightness_eq : tightness s.Point = ℵ_ ω := by
  refine le_antisymm ((tightness_le_character _).trans s.character_upper) ?_
  exact s.mu_le_of_coordinates fun _ ↦ s.tightness_coordinate

/-- The character of the scale subspace is the first singular cardinal. -/
public theorem character_eq : character s.Point = ℵ_ ω :=
  s.character_upper.antisymm (s.tightness_eq.symm.trans_le (tightness_le_character _))

end TopologyByExample.KojmanShelah.Scale

/-! ## Invariants equal to the cardinality -/

open Cardinal Filter Order Set
open scoped Ordinal

namespace TopologyByExample.KojmanShelah.Scale

open RudinDowker Cardinals

variable (s : Scale)

/-- The cardinality with the standard infinite floor. -/
public theorem card_eq : Cardinals.card s.Point = ℵ_ (ω + 1) := by
  rw [Cardinals.card, cardinality, max_eq_right (aleph0_le_aleph _)]

private theorem rank_le {x y : s.Point} (h : ∀ n, x.val.coord n ≤ y.val.coord n) :
    s.rank x ≤ s.rank y := by
  by_contra! hlt
  obtain ⟨n, hn⟩ := ((s.represents_rank y).lt (s.represents_rank x) hlt).exists
  exact hn.not_ge (ordinal_le_ordinal.2 (h n))

/-- The Lindelöf degree is the full cardinality. -/
public theorem lindelofDegree_eq : lindelofDegree s.Point = ℵ_ (ω + 1) := by
  refine le_antisymm ((lindelofDegree_le_card _).trans_eq s.card_eq) ?_
  let U (x : s.Point) : Set s.Point := Subtype.val ⁻¹' box zero x.val.coord
  have hopen (x : s.Point) : IsOpen (U x) := (isOpen_box _ _).preimage continuous_subtypeVal
  have hcov : ⋃ x, U x = Set.univ :=
    eq_univ_of_forall fun x : s.Point ↦ mem_iUnion.2 ⟨x, mem_box_zero_self x.val⟩
  obtain ⟨A, hA, hsub⟩ :=
    exists_indexed_subcover_of_lindelofDegree_le (κ := lindelofDegree s.Point) le_rfl hopen hcov
  have hc : IsCofinal (range (fun x : A ↦ s.rank x.val)) := by
    intro α
    obtain ⟨_, ⟨y, rfl⟩, hy⟩ := s.cofinal_rank α
    have hym : y ∈ ⋃ x ∈ A, U x := by rw [hsub]; trivial
    obtain ⟨x, hx, hxy⟩ := mem_iUnion₂.1 hym
    exact ⟨_, ⟨⟨x, hx⟩, rfl⟩, hy.trans (s.rank_le (fun n ↦ (hxy n).2))⟩
  rw [← cof_level]
  exact (cof_le hc).trans (mk_range_le.trans (by simpa only [lift_id] using hA))

/-- Given a rank, there is a nonempty open set of points of strictly higher but
bounded ranks. -/
private theorem open_interval (α : Rank) :
    ∃ (β : Rank) (U : Set s.Point), IsOpen U ∧ U.Nonempty ∧
      ∀ y ∈ U, α < s.rank y ∧ s.rank y ≤ β := by
  classical
  obtain ⟨x, hx⟩ := s.exists_point_above α
  let l : Ambient := fun n ↦ if s.val α n < values x.val n then
    coordinate n (s.val α n) (s.mem α n).le else zero n
  have hl (n : ℕ) : l n < x.val.coord n := by
    by_cases hn : s.val α n < values x.val n
    · apply ordinal_lt_ordinal.1
      have he : ordinal (l n) = s.val α n := by
        simp only [l, ite_eq_left hn]
        exact ordinal_coordinate n _ (s.mem α n).le
      exact he.trans_lt hn
    · simpa only [l, ite_eq_right hn] using zero_lt_coord x.val n
  refine ⟨s.rank x, Subtype.val ⁻¹' box l x.val.coord, (isOpen_box _ _).preimage
    continuous_subtypeVal, ⟨x, fun n ↦ ⟨hl n, le_rfl⟩⟩, fun y hy ↦
      ⟨?_, s.rank_le (fun n ↦ (hy n).2)⟩⟩
  have hα : s.Represents (s.val α) α := Eventually.of_forall fun _ ↦ rfl
  apply hα.rank_lt (s.represents_rank y)
  apply Eventually.frequently
  filter_upwards [hx] with n hn
  have he : ordinal (l n) = s.val α n := by
    simp only [l, ite_eq_left hn]
    exact ordinal_coordinate n _ (s.mem α n).le
  exact he.symm.trans_lt (ordinal_lt_ordinal.2 (hy n).1)

/-- A rank sequence with gaps large enough to fit prescribed intervals. -/
private theorem separated_ranks (b : Rank → Rank) :
    ∃ a : Rank → Rank, ∀ i j, i < j → b (a i) < a j := by
  have stage (j : Rank) (p : ∀ i, i < j → Rank) : ∃ x, ∀ i (h : i < j), b (p i h) < x := by
    have hsize : #(Iio j) < cof Rank := by
      rw [cof_eq_cardinalMk]
      exact (mk_initial_rank j).trans_lt mu_lt_rank
    obtain ⟨x, hx⟩ := exists_above hsize (fun i ↦ b (p i.val i.property))
    exact ⟨x, fun i h ↦ hx ⟨i, h⟩⟩
  let a : Rank → Rank := wellFounded_lt.fix fun j p ↦ (stage j p).choose
  refine ⟨a, fun i j hij ↦ ?_⟩
  have he : a j = (stage j (fun i _ ↦ a i)).choose := by
    dsimp only [a]
    rw [WellFounded.fix_eq]
  rw [he]
  exact (stage j (fun i _ ↦ a i)).choose_spec i hij

/-- The space admits a cellular family of size `ℵ_(ω+1)`. -/
public theorem cellularity_eq : cellularity s.Point = ℵ_ (ω + 1) := by
  refine le_antisymm ((cellularity_le_card _).trans_eq s.card_eq) ?_
  choose b U ho hn hr using s.open_interval
  obtain ⟨a, ha⟩ := separated_ranks b
  let V (i : Rank) := U (a i)
  have hd : Pairwise (fun i j ↦ Disjoint (V i) (V j)) := by
    intro i j hij
    rw [disjoint_left]
    intro x hi hj
    obtain ⟨hi', hi''⟩ := hr (a i) x hi
    obtain ⟨hj', hj''⟩ := hr (a j) x hj
    rcases hij.lt_or_gt with h | h
    · exact hj'.not_ge (hi''.trans (ha i j h).le)
    · exact hi'.not_ge (hj''.trans (ha j i h).le)
  have hinj : Function.Injective V := by
    intro i j h
    by_contra hne
    obtain ⟨x, hx⟩ := hn (a i)
    exact disjoint_left.1 (hd hne) (show x ∈ V i from hx) (h ▸ (show x ∈ V i from hx))
  have hle : #(range V) ≤ cellularity s.Point := by
    apply mk_le_cellularity
    · rintro _ ⟨i, rfl⟩
      exact ⟨ho _, hn _⟩
    · rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ h
      exact hd (fun he ↦ h (congrArg V he))
  have he : #(range V) = #Rank := by simpa only [lift_id] using mk_range_eq_of_injective hinj
  rwa [he, mk_level] at hle

/-- The density is the full cardinality. -/
public theorem density_eq : density s.Point = ℵ_ (ω + 1) :=
  ((density_le_card _).trans_eq s.card_eq).antisymm
    (s.cellularity_eq.symm.trans_le (cellularity_le_density _))

/-- The weight is the full cardinality. -/
public theorem weight_eq : weight s.Point = ℵ_ (ω + 1) := by
  refine le_antisymm ((weight_le_max_card_character _).trans ?_)
    (s.density_eq.symm.trans_le (density_le_weight _))
  rw [s.card_eq, s.character_eq]
  exact max_le le_rfl (aleph.monotone (lt_add_one _).le)

end TopologyByExample.KojmanShelah.Scale
