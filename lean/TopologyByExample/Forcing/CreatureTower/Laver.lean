/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureTower.Decide
public import TopologyByExample.Forcing.ProperPreservation.OneStep
import all TopologyByExample.Forcing.PartitionForcing.OneStepSlalom
import Mathlib.Data.Set.Finite.Lattice

/-!
# Mathias forcing relative to a selective coideal has the Laver property

By a fusion the nodes with terms at most `n` decide, by pure extensions, all values at arguments
of width at most `2 ^ (n + 1)`. If `l` is the least member of the infinite part which is at least
`n`, there are at most `2 ^ (n + 1)` nodes with terms at most `l`, so the values decided form a
slalom.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CreatureTower

open TransitiveModel Mathias PartitionForcing ProperPreservation

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {H D F Z s t v A B X Y p q r i x y l : ZFSet.{u}}

/-! ### Counting nodes -/

/-- The nodes with terms below `j`, together with the stem. -/
private def low (s B : ZFSet.{u}) (j : ℕ) : Set ZFSet.{u} :=
  {t | Node s B t ∧ (t = s ∨ Above t (zfNat j))}

omit [TransitiveModel V] in
private theorem low_succ (j : ℕ) : low s B (j + 1) ⊆ low s B j ∪
    {t | zfNat j ∈ B ∧ t ∈ (fun t ↦ snoc t (zfNat j)) '' low s B j} := by
  rintro t ⟨ht, h⟩
  rcases h with rfl | ha
  · exact .inl ⟨ht, .inl rfl⟩
  cases ht with
  | base => exact .inl ⟨.base, .inl rfl⟩
  | @step t k ht hk hak =>
    obtain ⟨-, h2⟩ := above_snoc_iff.mp ha
    rcases ZFSet.mem_insert_iff.mp h2 with rfl | h2
    · exact .inr ⟨hk, t, ⟨ht, .inr hak⟩, rfl⟩
    · exact .inl ⟨.step ht hk hak, .inr (above_snoc_iff.mpr ⟨hak.mono h2 (zfNat_mem_omega j), h2⟩)⟩

private theorem low_zero : (low s B 0).encard ≤ 1 := by
  refine Set.encard_le_one_iff.mpr ?_
  have key {t} (ht : t ∈ low s B 0) : t = s := by
    obtain ⟨ht, h⟩ := ht
    refine h.elim id fun h ↦ ?_
    cases ht with
    | base => rfl
    | step _ _ _ => exact (ZFSet.notMem_empty _ (above_snoc_iff.mp h).2).elim
  exact fun a b ha hb ↦ (key ha).trans (key hb).symm

private theorem low_step (j : ℕ) :
    (low s B (j + 1)).encard ≤ 2 * (low s B j).encard := by
  refine (Set.encard_le_encard (low_succ j)).trans ((Set.encard_union_le _ _).trans ?_)
  rw [two_mul]
  refine add_le_add le_rfl (le_trans ?_
    (Set.encard_image_le (fun t ↦ snoc t (zfNat j)) (low s B j)))
  exact Set.encard_le_encard fun _ h ↦ h.2

private theorem low_gap {j : ℕ} (hj : zfNat j ∉ B) :
    (low s B (j + 1)).encard ≤ (low s B j).encard :=
  Set.encard_le_encard fun _ h ↦ (low_succ j h).resolve_right fun h ↦ hj h.1

private theorem low_le (j : ℕ) : (low s B j).encard ≤ 2 ^ j := by
  induction j with
  | zero => simpa using low_zero
  | succ j ih =>
    refine (low_step j).trans ?_
    rw [pow_succ, mul_comm]
    exact mul_le_mul_left ih 2

/-- If no member of `B` lies between `m` and `l`, there are few nodes with terms at most `l`. -/
private theorem low_bound {m l : ℕ} (hml : m ≤ l)
    (hgap : ∀ j, m ≤ j → j < l → zfNat j ∉ B) : (low s B (l + 1)).encard ≤ 2 ^ (m + 1) := by
  have key : ∀ l, m ≤ l → (∀ j, m ≤ j → j < l → zfNat j ∉ B) → (low s B l).encard ≤ 2 ^ m := by
    intro l hl
    induction l, hl using Nat.le_induction with
    | base => exact fun _ ↦ low_le m
    | succ l hl ih =>
      intro h
      exact (low_gap (h l hl l.lt_succ_self)).trans
        (ih fun j h1 h2 ↦ h j h1 (h2.trans l.lt_succ_self))
  refine (low_step l).trans ?_
  rw [pow_succ, mul_comm]
  exact mul_le_mul_left (key l hml hgap) 2

/-- Every node lies above a node with terms at most `l`, by terms beyond `l`. -/
private theorem exists_low (hB : B ⊆ ZFSet.omega) (l : ℕ) (h : Node s B t) :
    ∃ v ∈ low s B (l + 1), Node v (beyond (zfNat l) B) t := by
  induction h with
  | base => exact ⟨s, ⟨.base, .inl rfl⟩, .base⟩
  | @step t k ht hk ha ih =>
    obtain ⟨v, hv, hvt⟩ := ih
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp (hB hk)
    rcases lt_or_ge l n with hln | hnl
    · exact ⟨v, hv, .step hvt (mem_beyond.mpr ⟨hk, zfNat_mem_iff.mpr hln⟩) ha⟩
    · refine ⟨_, ⟨.step ht hk ha, .inr (above_snoc_iff.mpr ⟨ha.mono ?_ (zfNat_mem_omega _), ?_⟩)⟩,
        .base⟩
      all_goals exact zfNat_mem_iff.mpr (Nat.lt_succ_iff.mpr hnl)

/-! ### Deciding values -/

/-- The value at `i` is decided to be `x` below `q`. -/
private def Settles (P : ForcingPoset V) (D i x q : ZFSet.{u}) : Prop :=
  ∀ r, P.Le r q → ∃ w, P.Le w r ∧ ZFSet.pair w (ZFSet.pair i x) ∈ D

private theorem definable_settles (P : ForcingPoset V) (hD : D ∈ V) :
    Definable3 V (Settles P D) := by
  have hP := P.P_mem
  have hle := definable_le P
  have h : Definable3 V (fun i x q ↦ ∀ r ∈ P.P, P.Le r q →
      ∃ w ∈ P.P, P.Le w r ∧ ZFSet.pair w (ZFSet.pair i x) ∈ D) := by zfdef [hle]
  exact h.of_iff fun ρ _ ↦ ⟨fun h r hr ↦ let ⟨w, _, hw⟩ := h r hr.mem_left hr
    ⟨w, hw⟩, fun h r _ hr ↦ let ⟨w, hw⟩ := h r hr
      ⟨w, hw.1.mem_left, hw⟩⟩

private theorem Settles.below {P : ForcingPoset V} (h : Settles P D i x q) (hr : P.Le r q) :
    Settles P D i x r := fun w hw ↦ h w (hw.trans hr)

private theorem Settles.unique {P : ForcingPoset V} (hD : Table P p Z D) (h : Settles P D i x q)
    (h' : Settles P D i y q) (hq : q ∈ P.P) : x = y := by
  obtain ⟨w, hw, h1⟩ := h q (.refl hq)
  obtain ⟨w', hw', h2⟩ := h' w hw
  exact hD.uniq _ _ _ _ (hD.down _ _ _ _ h1 hw') h2

variable (hH : Coideal V H)

/-- One value is decided by shrinking the infinite part. -/
private theorem exists_settles (hF : ∀ n, (slice F n).Finite) (hD : Table (towerPoset hH) p Z D)
    (hDF : ∀ s n x, ZFSet.pair s (ZFSet.pair n x) ∈ D → ZFSet.pair n x ∈ F)
    (h : HCond V H s A) (hA : (towerPoset hH).Le (code s A) p) (i : ℕ) :
    ∃ B, HCond V H s B ∧ B ⊆ A ∧ ∃ x ∈ Z, Settles (towerPoset hH) D (zfNat i) x (code s B) := by
  let P := towerPoset hH
  have hDV := hD.mem
  have hiV : zfNat.{u} i ∈ V := trans omega_mem (zfNat_mem_omega i)
  have := (hF i).to_subtype
  let E (x : slice F i) := ZFSet.sep (fun w ↦ ZFSet.pair w (ZFSet.pair (zfNat i) x.val) ∈ D) P.P
  obtain ⟨B, hB, hBA, x, hx⟩ := hExists_colour hH h E (fun x ↦ by
      by_cases hxV : x.val ∈ V
      · exact sep_mem_of_definable (by zfdef) P.P_mem
      · refine Eq.mp (congrArg (· ∈ V) ?_) (empty_mem V)
        exact ((ZFSet.eq_empty _).mpr fun w hw ↦
          hxV (hD.pair_mem (ZFSet.mem_sep.mp hw).2).2.2).symm)
    fun r hr ↦ by
      obtain ⟨w, hw, x, hx⟩ := hD.dense _ (zfNat_mem_omega i) r (hr.trans hA)
      exact ⟨⟨x, hDF _ _ _ hx⟩, w, ZFSet.mem_sep.mpr ⟨hw.mem_left, hx⟩, hw⟩
  have hset : Settles P D (zfNat i) x (code s B) := fun r hr ↦ by
    obtain ⟨a, ha, w, -, hwr, hwa⟩ := hx r hr
    exact ⟨w, hwr, hD.down _ _ _ _ (ZFSet.mem_sep.mp ha).2 hwa⟩
  obtain ⟨w, -, hw⟩ := hset _ (.refl (hB.mem_P hH))
  exact ⟨B, hB, hBA, x, (hD.sub _ _ _ hw).2.2, hset⟩

/-- **Mathias forcing relative to a selective coideal has the Laver property.** -/
theorem hasLaverProperty_towerPoset : HasLaverProperty (towerPoset hH) := by
  refine .of_hit fun c γ hc hg h1 Z p₀ D F _ hF hD hDF hp₀ ↦ ?_
  let P := towerPoset hH
  obtain ⟨ρ, R₀, hρ, hρg, hρc⟩ := hc.exists_log hg h1
  have hR₀ := hρ.mem
  have hDV := hD.mem
  have hZ := hD.set
  have hset := definable_settles P hDV
  obtain ⟨M, hM⟩ := hρg 1
  obtain ⟨p, hp, hpd⟩ := hD.decide_many (.refl hp₀) M
  obtain ⟨s, A, h, rfl⟩ := (mem_towerP hH).mp hp.mem_left
  let R (n t X : ZFSet.{u}) := ∀ i ∈ ZFSet.omega.{u}, ∀ a ∈ ZFSet.omega.{u}, ZFSet.pair i a ∈ R₀ →
    a ⊆ insert n n → ∃ x ∈ Z, Settles P D i x (code t X)
  have hR : Definable3 V R := by
    have h1 : Definable3 V (fun i t X ↦ ∃ x ∈ Z, Settles P D i x (code t X)) :=
      DefinablePred.bex' (.const hZ) (hset.app (.var 1) (.var 0) (dt_code (.var 2) (.var 3)))
    unfold R
    zfdef [h1]
  obtain ⟨B, hB, hBA, hBR⟩ := hFusion_indexed hH h hR
    (fun n t X Y _ hX hY _ hYX h' i hi a ha hia han ↦ by
      obtain ⟨x, hx, hs⟩ := h' i hi a ha hia han
      exact ⟨x, hx, hs.below (hX.le_shrink hH hY hYX)⟩) fun n t X ht hX hXA ↦ by
      obtain ⟨m, hm⟩ := hρg (n + 2)
      have key (j : ℕ) : ∃ Y, HCond V H t Y ∧ Y ⊆ X ∧ ∀ i < j, ∃ x ∈ Z,
          Settles P D (zfNat i) x (code t Y) := by
        induction j with
        | zero => exact ⟨X, hX, fun _ h ↦ h, by simp⟩
        | succ j ih =>
          obtain ⟨Y, hY, hYX, hYs⟩ := ih
          obtain ⟨W, hW, hWY, x, hx, hs⟩ := exists_settles hH hF hD hDF hY
            ((h.le hH hY ht fun _ h ↦ hXA (hYX h)).trans hp) j
          refine ⟨W, hW, fun _ h ↦ hYX (hWY h), fun i hi ↦ ?_⟩
          rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hi | rfl
          · obtain ⟨x, hx, hs⟩ := hYs i hi
            exact ⟨x, hx, hs.below (hY.le_shrink hH hW hWY)⟩
          · exact ⟨x, hx, hs⟩
      obtain ⟨Y, hY, hYX, hYs⟩ := key m
      refine ⟨Y, hY, hYX, fun i hi a _ hia han ↦ ?_⟩
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
      obtain rfl := hρ.eq hia
      refine hYs i (not_le.mp fun hmi ↦ ?_)
      have := zfNat_subset_iff.mp (show zfNat (ρ i) ⊆ zfNat (n + 1) from han)
      have := hm i hmi
      omega
  have hBo := hB.inf.1
  have hBV := hB.mem
  -- the least large member of the infinite part
  have hnext (m : ℕ) : ∃ l : ℕ, m ≤ l ∧ zfNat.{u} l ∈ B ∧ ∀ j, m ≤ j → j < l → zfNat j ∉ B := by
    classical
    have hex : ∃ l : ℕ, m ≤ l ∧ zfNat.{u} l ∈ B := by
      obtain ⟨k, hk, hmk⟩ := hB.inf.2 _ (zfNat_mem_omega m)
      obtain ⟨l, rfl⟩ := mem_omega_iff.mp (hBo hk)
      exact ⟨l, (zfNat_mem_iff.mp hmk).le, hk⟩
    exact ⟨Nat.find hex, (Nat.find_spec hex).1, (Nat.find_spec hex).2, fun j h1 h2 h3 ↦
      Nat.find_min hex h2 ⟨h1, h3⟩⟩
  let Low (t l : ZFSet.{u}) := t = s ∨ ∀ v ∈ ran t, v ∈ insert l l
  let T (i x : ZFSet.{u}) := ∃ a ∈ ZFSet.omega.{u}, ZFSet.pair i a ∈ R₀ ∧ ∃ l ∈ B,
    a ⊆ insert l l ∧ (∀ j ∈ B, j ∈ l → insert j j ∈ a) ∧
      ∃ t ∈ nodes s B, Low t l ∧ Settles P D i x (code t (beyond l B))
  have hsV : s ∈ V := trans (finSeqs_mem_of_mem omega_mem) hB.seq
  have hT : Definable2 V T := by
    have hn := nodes_mem hB.toCond
    have hb : DefTerm V (fun ρ : ℕ → ZFSet.{u} ↦ beyond (ρ 1) B) :=
      .app2 definable_beyond3 (fun a ha b hb ↦ sep_mem_of_definable (by zfdef) hb) (.var 1)
        (.const hBV)
    have hr : Definable2 V (fun t l ↦ ∀ v ∈ ran t, v ∈ insert l l) :=
      ((PureDelta0.ball_ran 0 ((PureDelta0.eq 0 2).or (PureDelta0.mem 0 2))).toDefinablePred).of_iff
        fun _ _ ↦ forall₂_congr fun _ _ ↦ ZFSet.mem_insert_iff.symm
    have hs1 : DefinablePred V (fun ρ : ℕ → ZFSet.{u} ↦
        Settles P D (ρ 3) (ρ 4) (code (ρ 0) (beyond (ρ 1) B))) :=
      hset.app (.var 3) (.var 4) (dt_code (.var 0) hb)
    unfold T Low
    zfdef [hr, hs1]
  let S := ZFSet.pairSep (fun i x ↦ (i ∈ zfNat M ∧ ZFSet.pair (code s A) (ZFSet.pair i x) ∈ D) ∨
    (i ∉ zfNat M ∧ T i x)) ZFSet.omega Z
  have hpV : code s A ∈ V := trans P.P_mem hp.mem_left
  have hMV : zfNat.{u} M ∈ V := trans omega_mem (zfNat_mem_omega M)
  have hS : S ∈ V := pairSep_mem (by zfdef [hT]) omega_mem hZ
  have hSi {i x} : ZFSet.pair i x ∈ S ↔ i ∈ ZFSet.omega ∧ x ∈ Z ∧
      ((i ∈ zfNat M ∧ ZFSet.pair (code s A) (ZFSet.pair i x) ∈ D) ∨ (i ∉ zfNat M ∧ T i x)) := by
    refine ZFSet.mem_pairSep.trans ⟨?_, fun ⟨hi, hx, h⟩ ↦ ⟨_, hi, _, hx, rfl, h⟩⟩
    rintro ⟨_, hi, _, hx, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨hi, hx, h⟩
  have hcond {t} {l : ℕ} (hl : zfNat l ∈ B) (ht : Node s B t) (hv : Low t (zfNat l)) :
      HCond V H t (beyond (zfNat l) B) ∧ ∀ v ∈ ran t, v = zfNat l ∨ v ∈ zfNat l := by
    have hlow : ∀ v ∈ ran t, v = zfNat l ∨ v ∈ zfNat l := by
      rcases hv with rfl | hv
      · exact fun v hv ↦ .inr (hB.above _ hl v hv)
      · exact fun v h ↦ ZFSet.mem_insert_iff.mp (hv v h)
    exact ⟨hB.of_low ht hlow (hB.shrink hH (hH.beyond_mem hB.part (zfNat_mem_omega l))
      beyond_subset) fun k hk ↦ (mem_beyond.mp hk).2, hlow⟩
  refine ⟨code s B, (h.le_shrink hH hB hBA).trans hp, S, ⟨hS, fun z hz ↦ ?_, fun i ↦ ?_⟩,
    fun i hi ↦ ?_⟩
  · obtain ⟨n, hn, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hn, hy⟩
  · -- the number of values
    by_cases hiM : i < M
    · have : (slice S i).Subsingleton := fun x hx y hy ↦ by
        have key {x} (hx : x ∈ slice S i) :
            ZFSet.pair (code s A) (ZFSet.pair (zfNat i) x) ∈ D :=
          (hSi.mp hx).2.2.elim And.right fun h ↦ (h.1 (zfNat_mem_iff.mpr hiM)).elim
        exact hD.uniq _ _ _ _ (key hx) (key hy)
      exact (Set.encard_le_one_iff_subsingleton.mpr this).trans (by exact_mod_cast h1 i)
    obtain ⟨m, hm⟩ := Nat.exists_eq_succ_of_ne_zero
      (Nat.one_le_iff_ne_zero.mp (hM i (not_lt.mp hiM)))
    obtain ⟨l, hml, hlB, hgap⟩ := hnext m
    let val (t : ZFSet.{u}) : ZFSet.{u} := Classical.epsilon fun x ↦
      Settles P D (zfNat i) x (code t (beyond (zfNat l) B))
    have hsub : slice S i ⊆ val '' low s B (l + 1) := fun x hx ↦ by
      obtain ⟨-, a, -, hia, l', hl', hal, hj, t, ht, hv, hs⟩ :=
        (hSi.mp hx).2.2.resolve_left fun h ↦ hiM (zfNat_mem_iff.mp h.1)
      obtain rfl := hρ.eq hia
      obtain ⟨l', rfl⟩ := mem_omega_iff.mp (hBo hl')
      have h2 : ρ i ≤ l' + 1 := zfNat_subset_iff.mp hal
      obtain rfl : l' = l := by
        rcases lt_trichotomy l' l with hlt | he | hlt
        · exact (hgap l' (by omega) hlt hl').elim
        · exact he
        · have := zfNat_mem_iff.mp (show zfNat (l + 1) ∈ zfNat (ρ i) from
            hj _ hlB (zfNat_mem_iff.mpr hlt))
          omega
      have htn := (mem_nodes hB.seq hBo).mp ht
      exact ⟨t, ⟨htn, hv⟩, Settles.unique hD (Classical.epsilon_spec
        (p := fun x ↦ Settles P D (zfNat i) x (code t (beyond (zfNat l') B))) ⟨x, hs⟩) hs
          ((hcond hlB htn hv).1.mem_P hH)⟩
    refine (Set.encard_le_encard hsub).trans ((Set.encard_image_le _ _).trans
      ((low_bound hml hgap).trans ?_))
    have := hρc i
    rw [hm] at this
    exact_mod_cast this
  · -- the values are in the slalom
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    intro r hr
    by_cases hiM : i < M
    · obtain ⟨x, hx⟩ := hpd i hiM
      exact ⟨r, .refl hr.mem_left, x, hD.down _ _ _ _ hx (hr.trans (h.le_shrink hH hB hBA)),
        hSi.mpr ⟨hi, (hD.sub _ _ _ hx).2.2, .inl ⟨zfNat_mem_iff.mpr hiM, hx⟩⟩⟩
    obtain ⟨m, hm⟩ := Nat.exists_eq_succ_of_ne_zero
      (Nat.one_le_iff_ne_zero.mp (hM i (not_lt.mp hiM)))
    obtain ⟨l, hml, hlB, hgap⟩ := hnext m
    obtain ⟨t, X, hX, rfl, ht, hXB⟩ := hB.of_le hH hr
    obtain ⟨v, ⟨hv, hvl⟩, hvt⟩ := exists_low hBo l ht
    obtain ⟨hvc, hlow⟩ := hcond hlB hv hvl
    have hX' := hX.shrink hH (hH.beyond_mem hX.part (zfNat_mem_omega l)) beyond_subset
    have hle : P.Le (code t (beyond (zfNat l) X)) (code v (beyond (zfNat l) B)) :=
      hvc.le hH hX' hvt fun k hk ↦ mem_beyond.mpr
        ⟨hXB (beyond_subset hk), (mem_beyond.mp hk).2⟩
    have hal : zfNat (ρ i) ⊆ insert (zfNat.{u} l) (zfNat l) :=
      zfNat_subset_iff.mpr (show ρ i ≤ l + 1 by omega)
    obtain ⟨x, hx, hs⟩ := hBR l v hv hlow _ hlB (.inl rfl) _ hi _ (zfNat_mem_omega _) (hρ.val i) hal
    obtain ⟨w, hw, hwD⟩ := hs _ hle
    refine ⟨w, hw.trans (hX.le_shrink hH hX' beyond_subset), x, hwD, hSi.mpr ⟨hi, hx, .inr
      ⟨fun h ↦ hiM (zfNat_mem_iff.mp h), _, zfNat_mem_omega _, hρ.val i, _, hlB, hal,
        fun j hj hjl ↦ ?_, v, (mem_nodes hB.seq hBo).mpr hv, hvl, hs⟩⟩⟩
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp (hBo hj)
    have : j < m := not_le.mp fun h ↦ hgap j h (zfNat_mem_iff.mp hjl) hj
    exact zfNat_mem_iff.mpr (show j + 1 < ρ i by omega)

end TopologyByExample.Forcing.CreatureTower
