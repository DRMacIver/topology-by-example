/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.QuasiDefs
import Mathlib.Tactic.Linarith

/-!
# From convergent strategies to complete quasi-metrics

Well-order the replies covering each region of a strategy tree. Supplement
the original distance with penalties for moving to later regions at each
level. A forward Cauchy sequence then settles on a branch. To guarantee
convergence in reverse as well, schedule tests of the forward radii of the
selected regions and give priority to the points failing those tests.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


open Topology Filter Set TopologicalSpace Function

namespace TopologyByExample

namespace QuasiGameMetric

variable {X : Type*}

private noncomputable def weight (i : ℕ) : ℝ := 1 / (i + 1 : ℝ)

private theorem weight_pos (i : ℕ) : 0 < weight i := by unfold weight; positivity

private theorem weight_anti : Antitone weight := by
  intro i j hij
  exact one_div_le_one_div_of_le (by positivity) (add_le_add_left (Nat.cast_le.mpr hij) _)

section Penalties

variable (P : ℕ → X → X → Prop)

open Classical in
private noncomputable def fee (x y : X) (i : ℕ) : ℝ :=
  if P i x y then 0 else weight i

private noncomputable def extra (x y : X) : ℝ := ⨆ i, fee P x y i

private theorem fee_le (x y : X) (i : ℕ) : fee P x y i ≤ weight i := by
  unfold fee
  split
  · exact (weight_pos _).le
  · exact le_rfl

private theorem extra_nonneg (x y : X) : 0 ≤ extra P x y := by
  refine Real.iSup_nonneg fun i ↦ ?_
  unfold fee
  split
  · exact le_rfl
  · exact (weight_pos _).le

private theorem of_extra_lt {x y : X} {i : ℕ} (h : extra P x y < weight i) : P i x y := by
  have hb : BddAbove (range (fee P x y)) := by
    refine ⟨weight 0, ?_⟩
    rintro _ ⟨j, rfl⟩
    exact (fee_le _ _ _ _).trans (weight_anti (Nat.zero_le _))
  by_contra hn
  have hl := (le_ciSup hb i).trans_lt h
  simp [fee, hn] at hl

private theorem extra_small {x y : X} {N : ℕ}
    (h : ∀ i ∈ Iio N, P i x y) : extra P x y ≤ weight N := by
  refine ciSup_le fun i ↦ ?_
  rcases lt_or_ge i N with hi | hi
  · rw [fee, ite_eq_left (h i hi)]
    exact (weight_pos _).le
  · exact (fee_le _ _ _ _).trans (weight_anti hi)

private theorem extra_triangle (ht : ∀ i x y z, P i x y → P i y z → P i x z)
    (x y z : X) : extra P x z ≤ extra P x y + extra P y z := by
  refine ciSup_le fun i ↦ ?_
  by_cases h : weight i ≤ extra P x y + extra P y z
  · exact (fee_le _ _ _ _).trans h
  have hxy : extra P x y < weight i :=
    lt_of_le_of_lt (le_add_of_nonneg_right (extra_nonneg _ _ _)) (lt_of_not_ge h)
  have hyz : extra P y z < weight i :=
    lt_of_le_of_lt (le_add_of_nonneg_left (extra_nonneg _ _ _)) (lt_of_not_ge h)
  rw [fee, ite_eq_left (ht i x y z (of_extra_lt _ hxy) (of_extra_lt _ hyz))]
  exact add_nonneg (extra_nonneg _ _ _) (extra_nonneg _ _ _)

private def Stable (u : ℕ → X) : Prop :=
  ∀ i : ℕ, ∃ N : ℕ, ∀ j ≥ N, ∀ k ≥ j, P i (u j) (u k)

private theorem extra_eventually {ι : Type*} {l : Filter ι} {u v : ι → X} {ε : ℝ} (hε : 0 < ε)
    (hp : ∀ i, ∀ᶠ j in l, P i (u j) (v j)) : ∀ᶠ j in l, extra P (u j) (v j) < ε := by
  obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
  have ha : ∀ᶠ j in l, ∀ i ∈ Iio N, P i (u j) (v j) :=
    (eventually_all_finite (finite_Iio N)).mpr fun i _ ↦ hp i
  exact ha.mono fun _ hj ↦ (extra_small _ hj).trans_lt hN

variable [TopologicalSpace X]

/-- Enforce a sequence of transitive neighbourhood conditions using decreasing penalties. -/
private theorem by_penalties (q : CompatibleQuasiMetric X)
    (ht : ∀ i x y z, P i x y → P i y z → P i x z)
    (ho : ∀ i x, ∀ᶠ y in 𝓝 x, P i x y)
    (h : ∀ u : ℕ → X, Stable P u → ∃ z, Tendsto u atTop (𝓝 z) ∧
      (∀ ε : ℝ, 0 < ε → ∀ᶠ n in atTop, q.d (u n) z < ε) ∧
      ∀ i : ℕ, ∀ᶠ n in atTop, P i (u n) z) :
    CompletelyQuasiMetrizableSpace X := by
  let d (x y : X) := max (q.d x y) (extra P x y)
  have hself (x : X) : d x x = 0 := by
    have hx (i) : P i x x := mem_of_mem_nhds (ho i x)
    have hx' : extra P x x ≤ 0 := ciSup_le fun i ↦ by simp [fee, hx]
    exact (max_eq_left (by simpa only [q.self] using hx' : extra P x x ≤ q.d x x)).trans
      (q.self x)
  have hzero (x y : X) (hxy : d x y = 0) : q.d x y = 0 :=
    le_antisymm ((le_max_left ..).trans_eq hxy) (q.nonneg x y)
  have htri (x y z : X) : d x z ≤ d x y + d y z :=
    max_le ((q.triangle x y z).trans (add_le_add (le_max_left ..) (le_max_left ..)))
      ((extra_triangle P ht x y z).trans (add_le_add (le_max_right ..) (le_max_right ..)))
  have hb (x : X) : (𝓝 x).HasBasis (fun ε : ℝ ↦ 0 < ε) (fun ε ↦ {y | d x y < ε}) := by
    refine ⟨fun U ↦ ⟨fun hu ↦ ?_, ?_⟩⟩
    · obtain ⟨ε, hε, hs⟩ := (q.basis x).mem_iff.mp hu
      exact ⟨ε, hε, fun y hy ↦ hs ((le_max_left (q.d x y) (extra P x y)).trans_lt hy)⟩
    · rintro ⟨ε, hε, hs⟩
      have hx : ∀ᶠ y in 𝓝 x, extra P x y < ε :=
        extra_eventually P (u := fun _ ↦ x) (v := id) hε (ho · x)
      exact mem_of_superset (inter_mem ((q.basis x).mem_of_mem hε) hx)
        fun y hy ↦ hs (show d x y < ε from max_lt_iff.mpr ⟨hy.1, hy.2⟩)
  refine ⟨⟨d, fun x y ↦ (q.nonneg x y).trans (le_max_left ..), hself,
    fun x y h₁ h₂ ↦ q.sep x y (hzero _ _ h₁) (hzero _ _ h₂), htri, hb⟩, fun u hu ↦ ?_⟩
  have hp : Stable P u := by
    intro i
    obtain ⟨N, hN⟩ := hu _ (weight_pos i)
    exact ⟨N, fun j hj k hk ↦ of_extra_lt P
      (lt_of_le_of_lt (le_max_right ..) (hN j hj k hk))⟩
  obtain ⟨z, hz, hd, hpz⟩ := h u hp
  refine ⟨z, fun ε hε ↦ ?_⟩
  have h₁ := extra_eventually P (u := fun _ ↦ z) (v := u) hε (fun i ↦ hz.eventually (ho i z))
  have h₂ := extra_eventually P (u := u) (v := fun _ ↦ z) hε hpz
  filter_upwards [hz.eventually ((q.basis z).mem_of_mem hε), hd ε hε, h₁, h₂] with n hn hn' ha hb
  exact ⟨max_lt_iff.mpr ⟨hn, ha⟩, max_lt_iff.mpr ⟨hn', hb⟩⟩

end Penalties

section Priorities

variable {I : Type*} [LinearOrder I] (f : ℕ → X → I)

/-- At the first differing index before level n, y has priority over x. Ties are allowed. -/
private def prior : ℕ → X → X → Prop
  | 0, _, _ => True
  | n + 1, x, y => prior n x y ∧ (prior n y x → f n y ≤ f n x)

private theorem prior_trans (n : ℕ) (x y z : X) :
    prior f n x y → prior f n y z → prior f n x z := by
  induction n generalizing x y z with
  | zero => exact fun _ _ ↦ trivial
  | succ n ih =>
    intro h k
    exact ⟨ih _ _ _ h.1 k.1, fun l ↦ (k.2 (ih z x y l h.1)).trans
      (h.2 (ih y z x k.1 l))⟩

private theorem stable_prior [WellFoundedLT I] {u : ℕ → X}
    (hu : Stable (prior f) u) (n : ℕ) :
    ∃ a, ∀ᶠ i in atTop, prior f n a (u i) ∧ prior f n (u i) a := by
  induction n with
  | zero => exact ⟨u 0, .of_forall fun _ ↦ ⟨trivial, trivial⟩⟩
  | succ n ih =>
    obtain ⟨a, ha⟩ := ih
    obtain ⟨N, hN⟩ := hu (n + 1)
    obtain ⟨M, hM⟩ := eventually_atTop.mp (ha.and (eventually_ge_atTop N))
    obtain ⟨_, ⟨i, hi, rfl⟩, hmin⟩ := wellFounded_lt.has_min ((f n ∘ u) '' Ici M)
      (nonempty_Ici.image _)
    refine ⟨u i, ?_⟩
    filter_upwards [eventually_ge_atTop i] with j hj
    have hji := hN i (hM i hi).2 j hj
    refine ⟨hji, prior_trans f n _ _ _ (hM j (le_trans hi hj)).1.2 (hM i hi).1.1,
      fun _ ↦ le_of_not_gt ?_⟩
    exact hmin _ ⟨j, le_trans hi hj, rfl⟩

end Priorities

variable [TopologicalSpace X]

private structure Node (X : Type*) [TopologicalSpace X] (n : ℕ) where
  hist : Fin n → X × Set X
  W : Set X
  openW : IsOpen W

private noncomputable def scale (n : ℕ) : ℝ := weight (Nat.unpair n).1

private abbrev Strategy (X : Type*) := (n : ℕ) → (Fin n → X × Set X) → X × Set X → Set X

private abbrev Label (X : Type*) := Bool ×ₗ X

variable (q : CompatibleQuasiMetric X) (V : Strategy X)

/-- Give priority to points from which the region extends beyond the scheduled radius. -/
private def target {n : ℕ} (s : Node X n) (b : Bool) : Set X :=
  if b then s.W else s.W ∩ interior {x | ∃ y ∈ s.W, scale n < q.d x y}

private theorem target_open {n : ℕ} (s : Node X n) (b : Bool) : IsOpen (target q s b) := by
  cases b
  · exact s.openW.inter isOpen_interior
  · exact s.openW

private theorem target_sub {n : ℕ} (s : Node X n) (b : Bool) : target q s b ⊆ s.W := by
  cases b
  · exact inter_subset_left
  · exact Subset.rfl

private theorem target_bad {n : ℕ} {s : Node X n} {x y : X} (hx : x ∈ s.W) (hy : y ∈ s.W)
    (h : scale n < q.d x y) : x ∈ target q s false := by
  refine ⟨hx, mem_interior_iff_mem_nhds.mpr <|
    mem_of_superset ((q.basis x).mem_of_mem (sub_pos.mpr h)) fun z hz ↦ ⟨y, hy, ?_⟩⟩
  change q.d x z < q.d x y - scale n at hz
  linarith [q.triangle x z y]

private def move {n : ℕ} (s : Node X n) (a : Label X) : X × Set X :=
  ((ofLex a).2, target q s (ofLex a).1)

private def child {n : ℕ} (s : Node X n) (a : Label X) : Node X (n + 1) :=
  ⟨Fin.snoc (α := fun _ ↦ X × Set X) s.hist (move q s a),
    interior (V n s.hist (move q s a)), isOpen_interior⟩

private def allowed {n : ℕ} (s : Node X n) (x : X) (a : Label X) : Prop :=
  (move q s a).1 ∈ (move q s a).2 ∧ x ∈ (child q V s a).W

private def Legal : Prop :=
  ∀ n t (p : X × Set X), p.2 ∈ 𝓝 p.1 → V n t p ∈ 𝓝 p.1 ∧ V n t p ⊆ p.2

private theorem at_mark (hv : Legal V) {n : ℕ} (s : Node X n)
    {x : X} {b : Bool} (hx : x ∈ target q s b) : allowed q V s x (toLex (b, x)) :=
  ⟨hx, mem_interior_iff_mem_nhds.mpr
    (hv n s.hist (x, target q s b) ((target_open q s b).mem_nhds hx)).1⟩

variable [LinearOrder X]

private theorem choose_label [WellFoundedLT X] (hv : Legal V) (n : ℕ) (s : Node X n) (x : X) :
    ∃ a : Label X, x ∈ s.W → allowed q V s x a ∧ ∀ b, allowed q V s x b → a ≤ b := by
  by_cases hx : x ∈ s.W
  · obtain ⟨a, ha, hm⟩ := wellFounded_lt.has_min {b | allowed q V s x b}
      ⟨toLex (true, x), at_mark q V hv s (b := true) hx⟩
    exact ⟨a, fun _ ↦ ⟨ha, fun b hb ↦ le_of_not_gt (hm b hb)⟩⟩
  · exact ⟨toLex (true, x), fun h ↦ (hx h).elim⟩

private abbrev Labels (X : Type*) [TopologicalSpace X] := (n : ℕ) → Node X n → X → Label X

variable (L : Labels X)

private def firstNode (X : Type*) [TopologicalSpace X] : Node X 0 :=
  ⟨Fin.elim0, univ, isOpen_univ⟩

private def path (x : X) : (n : ℕ) → Node X n :=
  Nat.rec (motive := Node X) (firstNode X) fun n s ↦ child q V s (L n s x)

private def code (n : ℕ) (x : X) : Label X := L n (path q V L x n) x

private def Minimal : Prop :=
  ∀ (n : ℕ) (s : Node X n) (x : X), x ∈ s.W →
    allowed q V s x (L n s x) ∧ ∀ b, allowed q V s x b → L n s x ≤ b

private theorem mem_path (hl : Minimal q V L) (x : X) (n : ℕ) :
    x ∈ (path q V L x n).W := by
  induction n with
  | zero => exact mem_univ x
  | succ n ih => exact (hl n _ x ih).1.2

private theorem same_path {n : ℕ} {x y : X} (h : prior (code q V L) n x y)
    (k : prior (code q V L) n y x) : path q V L x n = path q V L y n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    change child q V (path q V L x n) (code q V L n x) =
      child q V (path q V L y n) (code q V L n y)
    rw [ih h.1 k.1, le_antisymm (k.2 h.1) (h.2 k.1)]

private theorem prior_of_mem (hv : Legal V) (hl : Minimal q V L) (x y : X) (n : ℕ)
    (hy : y ∈ (path q V L x n).W) : prior (code q V L) n x y := by
  induction n with
  | zero => trivial
  | succ n ih =>
    have hmark := (hl n _ x (mem_path q V L hl x n)).1.1
    have hx := (hv n (path q V L x n).hist (move q (path q V L x n) (code q V L n x))
      ((target_open q _ _).mem_nhds hmark)).2
    have h := ih (target_sub q _ _ (hx (interior_subset hy)))
    refine ⟨h, fun k ↦ ?_⟩
    have he := same_path q V L h k
    have hmin := (hl n _ y (mem_path q V L hl y n)).2
    change L n (path q V L y n) y ≤ code q V L n x
    rw [← he] at hmin ⊢
    exact hmin _ ⟨hmark, hy⟩

private def Wins : Prop :=
  ∀ p : ℕ → X × Set X, (∀ n, (p n).2 ∈ 𝓝 (p n).1) →
    (∀ n, (p (n + 1)).2 ⊆ V n (fun i ↦ p i) (p n)) →
    ∃ x, (∀ n, x ∈ (p n).2) ∧ ∀ U ∈ 𝓝 x, ∃ n, (p n).2 ⊆ U

/-- The stable branch converges. Its priority choices also force reverse convergence. -/
private theorem realize (hv : Legal V) (hw : Wins V) (u : ℕ → X)
    (s : (n : ℕ) → Node X n) (b : ℕ → Label X)
    (hne : ∀ n, s (n + 1) = child q V (s n) (b n))
    (hallowed : ∀ n, ∀ᶠ i in atTop, allowed q V (s n) (u i) (b n) ∧
      ∀ a, allowed q V (s n) (u i) a → b n ≤ a) :
    ∃ z, Tendsto u atTop (𝓝 z) ∧ (∀ ε : ℝ, 0 < ε → ∀ᶠ n in atTop, q.d (u n) z < ε) ∧
      ∀ n, z ∈ (s n).W := by
  let p (n : ℕ) := move q (s n) (b n)
  have hp (n : ℕ) : (p n).2 ∈ 𝓝 (p n).1 :=
    (target_open q _ _).mem_nhds (hallowed n).exists.choose_spec.1.1
  have hist (n : ℕ) : (s n).hist = fun i : Fin n ↦ p i.val := by
    induction n with
    | zero => funext i; exact Fin.elim0 i
    | succ n ih =>
      rw [hne]
      change Fin.snoc (α := fun _ ↦ X × Set X) (s n).hist (p n) = _
      rw [ih]
      funext i
      refine Fin.lastCases ?_ (fun j ↦ ?_) i
      · rw [Fin.snoc_last]; rfl
      · rw [Fin.snoc_castSucc]; rfl
  have hs (n : ℕ) : (s (n + 1)).W ⊆ V n (s n).hist (p n) := by
    rw [hne]
    exact interior_subset
  have hpW (n : ℕ) : (p n).2 ⊆ (s n).W := target_sub q _ _
  have hsub (n : ℕ) : (s (n + 1)).W ⊆ (p n).2 := (hs n).trans (hv _ _ _ (hp n)).2
  have hanti : Antitone fun n ↦ (s n).W :=
    antitone_nat_of_succ_le fun n ↦ (hsub n).trans (hpW n)
  obtain ⟨z, hz, hb⟩ := hw p hp fun n ↦ by
    rw [← hist]
    exact (hpW _).trans (hs n)
  have hzw (n : ℕ) := hpW n (hz n)
  have hbase : ∀ U ∈ 𝓝 z, ∃ n, (s n).W ⊆ U := by
    intro U hU
    obtain ⟨n, hn⟩ := hb U hU
    exact ⟨n + 1, (hsub n).trans hn⟩
  have huw (n : ℕ) : ∀ᶠ i in atTop, u i ∈ (s n).W := by
    filter_upwards [hallowed n] with i hi
    apply (hsub n).trans (hpW n)
    rw [hne]
    exact hi.1.2
  refine ⟨z, tendsto_def.mpr ?_, ?_, hzw⟩
  · intro U hU
    obtain ⟨n, hn⟩ := hbase U hU
    exact mem_of_superset (huw n) fun _ hi ↦ hn hi
  · intro ε hε
    obtain ⟨k, hk⟩ := exists_nat_one_div_lt hε
    obtain ⟨N, hN⟩ := hbase _ ((q.basis z).mem_of_mem (weight_pos k))
    let n := Nat.pair k N
    have hscl : scale n = weight k := by simp [scale, n]
    have hsmall := (hanti (Nat.right_le_pair k N)).trans hN
    have hflag : (ofLex (b n)).1 = true := by
      have hzn : z ∈ target q (s n) (ofLex (b n)).1 := hz n
      cases h : (ofLex (b n)).1 with
      | true => rfl
      | false =>
        rw [h] at hzn
        obtain ⟨y, hy, hy'⟩ := interior_subset hzn.2
        rw [hscl] at hy'
        exact (not_lt.mpr hy'.le (hsmall hy)).elim
    filter_upwards [hallowed n, huw n] with i hi hui
    by_contra! hge
    have hx := target_bad q hui (hzw n) (hscl.trans_lt (lt_of_lt_of_le hk hge))
    have hle := hi.2 _ (at_mark q V hv _ hx)
    have hc := (Prod.Lex.toLex_le_toLex'.mp
      (show toLex (ofLex (b n)) ≤ toLex (false, u i) from hle)).1
    simp only [hflag] at hc
    exact (by decide : ¬ true ≤ false) hc

/-- Read off a branch from the eventual values of the least nodes covering the terms. -/
private theorem complete [WellFoundedLT X] (hv : Legal V) (hw : Wins V)
    (hl : Minimal q V L) : CompletelyQuasiMetrizableSpace X := by
  refine by_penalties (prior (code q V L)) q (prior_trans _) ?_ ?_
  · intro n x
    exact mem_of_superset ((path q V L x n).openW.mem_nhds (mem_path q V L hl x n))
      fun y hy ↦ prior_of_mem q V L hv hl x y n hy
  intro u hu
  choose a ha using stable_prior (code q V L) hu
  let s (n : ℕ) := path q V L (a n) n
  let b (n : ℕ) := code q V L n (a (n + 1))
  have hpath (n : ℕ) : ∀ᶠ i in atTop, path q V L (u i) n = s n :=
    (ha n).mono fun _ ht ↦ same_path q V L ht.2 ht.1
  have hcode (n : ℕ) : ∀ᶠ i in atTop, code q V L n (u i) = b n :=
    (ha (n + 1)).mono fun _ ht ↦ le_antisymm (ht.1.2 ht.2.1) (ht.2.2 ht.1.1)
  have hne (n : ℕ) : s (n + 1) = child q V (s n) (b n) := by
    obtain ⟨i, hi, hj, hk⟩ := ((hpath n).and ((hcode n).and (hpath (n + 1)))).exists
    rw [← hi, ← hj, ← hk]
    rfl
  have hallowed (n : ℕ) : ∀ᶠ i in atTop, allowed q V (s n) (u i) (b n) ∧
      ∀ c, allowed q V (s n) (u i) c → b n ≤ c := by
    filter_upwards [hpath n, hcode n] with i hi hj
    rw [← hi, ← hj]
    exact hl n _ (u i) (mem_path q V L hl (u i) n)
  obtain ⟨z, hz, hd, hmem⟩ := realize q V hv hw u s b hne hallowed
  refine ⟨z, hz, hd, fun n ↦ ?_⟩
  filter_upwards [hpath n] with i hi
  exact prior_of_mem q V L hv hl _ _ _ (by rw [hi]; exact hmem n)

end QuasiGameMetric

open QuasiGameMetric

/-- A convergent winning strategy suffices for complete quasi-metrizability
as soon as a compatible quasi-metric is available. -/
public theorem QuasiMetrizableSpace.completelyQuasiMetrizable {X : Type*} [TopologicalSpace X]
    (h : QuasiMetrizableSpace X) (hc : ConvergentlyStronglyChoquetSpace X) :
    CompletelyQuasiMetrizableSpace X := by
  classical
  obtain ⟨q⟩ := h
  obtain ⟨V, hv, hw⟩ := hc
  let : LinearOrder X := linearOrderOfSTO WellOrderingRel
  have : WellFoundedLT X := ⟨WellOrderingRel.isWellOrder.wf.apply⟩
  choose L hl using choose_label q V hv
  exact complete q V L hv hw hl

end TopologyByExample
