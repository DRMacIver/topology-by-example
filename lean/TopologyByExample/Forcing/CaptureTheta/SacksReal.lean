/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTheta.PullName
public import TopologyByExample.Forcing.CaptureTheta.ExtraStart
public import TopologyByExample.Forcing.CaptureBorelStep.BuildTable
public import TopologyByExample.Forcing.Examples.CichonInternal

/-!
# Canonical generic Sacks tuple names on `extraZero c n = J^n`

For any construction `c : Construction M.carrier` and arity `n : ℕ`, we define
the canonical `(extraZero c n).P`-name `sacksTupleName c n` for the generic
`n`-tuple of Cantor reals added by `J^n`, and prove:

1. `bitForced`: `p` forces the `j`-th bit of coordinate `i` to be `b`.
2. `sacksCoordName_mem`, `sacksCoordName_isName`, `sacksTupleName_mem`,
   `sacksTupleName_isName`.
3. `sacksCoordName_val_mem_cantor`: in every generic `G` for `extraZero c n`,
   each coordinate evaluates to an internal Cantor real in `M[G]`.
4. `sacksTupleName_mem_tuples`: `val G (sacksTupleName c n)` belongs to
   `tuples M[G] (cantorRealsIn M[G]) (zfNat n)`.
5. `sacksTupleName_dropLast`: forgetting the last `k` coordinates of
   `val G (sacksTupleName c (n + k))` equals
   `val (projImage (extraZero c n) (forgetZero c n k) G) (sacksTupleName c n)`.
6. `inTreeBody_of_generic`: for every `p ∈ G` and `i ∈ zfNat n`, the `i`-th
   generic Sacks real lies in the closed body `[apply p i]`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureBorelStep

variable {M : CTM.{u}} {G : Set ZFSet.{u}} {c : Construction M.carrier}
  {n k : ℕ} {p q r i j b s t T u : ZFSet.{u}}

/-! ### Extending nodes inside a Sacks tree to arbitrary finite length -/

/-- Every node `t` in a Sacks tree `T` extends to a node of length `m` whenever
`dom t = zfNat r` with `r ≤ m`. -/
@[nolint unusedArguments]
theorem exists_ext_len_of_sacksTree {V : Set ZFSet.{u}} [TransitiveModel V]
    (hT : IsSacksTree V T) (m : ℕ) :
    ∀ t ∈ T, ∀ r ≤ m, dom t = zfNat r → ∃ u ∈ T, t ⊆ u ∧ dom u = zfNat m := by
  induction m with
  | zero =>
    intro t ht r hr hdom
    have hr0 : r = 0 := by omega
    subst hr0
    exact ⟨t, ht, fun _ h ↦ h, hdom⟩
  | succ m ih =>
    intro t ht r hr hdom
    by_cases hrm : r = m + 1
    · subst hrm; exact ⟨t, ht, fun _ h ↦ h, hdom⟩
    · obtain ⟨v, hvT, htv, hdomv⟩ := ih t ht r (by omega) hdom
      obtain ⟨w, hwT, hvw, hspl⟩ := hT.exists_split hvT
      obtain ⟨mw, hmw, hwf⟩ := mem_finSeqs.mp (hT.subset_finSeqs hwT)
      obtain ⟨nw, rfl⟩ := mem_omega_iff.mp hmw
      have hdomw : dom w = zfNat nw := dom_eq_of_isFunc hwf
      have hsub_len : m ≤ nw := by
        by_contra hlt
        have hlt' : nw < m := Nat.lt_of_not_ge hlt
        have hmem : zfNat.{u} nw ∈ dom v := by
          rw [hdomv]
          exact mem_zfNat_nat_iff.mpr ⟨nw, hlt', rfl⟩
        obtain ⟨y, hy⟩ := mem_dom.mp hmem
        have hnw : zfNat.{u} nw ∈ dom w := mem_dom.mpr ⟨y, hvw hy⟩
        rw [hdomw] at hnw
        obtain ⟨a, ha, he⟩ := mem_zfNat_nat_iff.mp hnw
        have := zfNat_injective he
        omega
      by_cases hnw_eq : nw = m
      · subst hnw_eq
        refine ⟨snoc w ∅, hspl.1, fun z hz ↦ subset_snoc w ∅ (hvw (htv hz)), ?_⟩
        rw [show (∅ : ZFSet.{u}) = zfNat.{u} 0 from rfl,
          dom_snoc (hT.subset_finSeqs hwT) (zfNat_mem_omega 0), hdomw]
        exact ZFSet.ext fun x ↦ by
          simp [zfNat, ZFSet.mem_insert_iff]
      · have hm1_le : m + 1 ≤ nw := by omega
        have hsub : zfNat.{u} (m + 1) ⊆ zfNat nw := by
          intro x hx
          obtain ⟨a, ha, rfl⟩ := mem_zfNat_nat_iff.mp hx
          exact mem_zfNat_nat_iff.mpr ⟨a, by omega, rfl⟩
        let u := restrict w (zfNat (m + 1))
        have hu_func : ZFSet.IsFunc (zfNat (m + 1)) ZFSet.omega.{u} u := by
          refine ⟨fun z hz ↦ ?_, fun a ha ↦ ?_⟩
          · obtain ⟨hzm, a, ha, y, rfl⟩ := mem_restrict.mp hz
            exact ZFSet.pair_mem_prod.mpr ⟨ha, (ZFSet.pair_mem_prod.mp (hwf.1 hzm)).2⟩
          · obtain ⟨y, hy, huniq⟩ := hwf.2 a (hsub ha)
            exact ⟨y, pair_mem_restrict.mpr ⟨hy, ha⟩,
              fun y' hy' ↦ huniq y' (pair_mem_restrict.mp hy').1⟩
        have hu_fin : u ∈ finSeqs ZFSet.omega.{u} :=
          mem_finSeqs.mpr ⟨zfNat (m + 1), zfNat_mem_omega (m + 1), hu_func⟩
        have hu_sub_w : u ⊆ w := fun z hz ↦ (mem_restrict.mp hz).1
        have hu_mem : u ∈ T := hT.prefix_mem hwT hu_fin hu_sub_w
        have htu : t ⊆ u := by
          intro z hz
          have hz_v := htv hz
          have hz_w := hvw hz_v
          obtain ⟨mv, -, hvf⟩ := mem_finSeqs.mp (hT.subset_finSeqs hvT)
          obtain ⟨a, -, y, -, rfl⟩ := ZFSet.mem_prod.mp (hvf.1 hz_v)
          have hdom_a : a ∈ zfNat m := hdomv ▸ mem_dom.mpr ⟨y, hz_v⟩
          obtain ⟨av, hav, rfl⟩ := mem_zfNat_nat_iff.mp hdom_a
          exact pair_mem_restrict.mpr ⟨hz_w, mem_zfNat_nat_iff.mpr ⟨av, by omega, rfl⟩⟩
        exact ⟨u, hu_mem, htu, dom_eq_of_isFunc hu_func⟩

/-- Every Sacks tree contains a node of every finite length `m`. -/
theorem exists_len_of_sacksTree {V : Set ZFSet.{u}} [TransitiveModel V]
    (hT : IsSacksTree V T) (m : ℕ) :
    ∃ u ∈ T, dom u = zfNat m := by
  have hdom0 : dom (∅ : ZFSet.{u}) = zfNat 0 := by
    ext x; rw [mem_dom]
    change (∃ y, ZFSet.pair x y ∈ (∅ : ZFSet.{u})) ↔ x ∈ (∅ : ZFSet.{u})
    exact ⟨fun ⟨_, hy⟩ ↦ (ZFSet.notMem_empty _ hy).elim,
      fun hx ↦ (ZFSet.notMem_empty _ hx).elim⟩
  obtain ⟨u, hu, -, hdom⟩ := exists_ext_len_of_sacksTree hT m ∅ hT.2.2.1 0 (Nat.zero_le m) hdom0
  exact ⟨u, hu, hdom⟩

/-- Every node `t` in a `sacksSubtree T u` is unique among nodes of length `dom u`. -/
@[nolint unusedArguments]
theorem mem_sacksSubtree_eq_of_dom {V : Set ZFSet.{u}} [TransitiveModel V]
    (hT : IsSacksTree V T) (hu : u ∈ T) {m : ℕ} (hdomu : dom u = zfNat m)
    (ht : t ∈ sacksSubtree T u) (hdomt : dom t = zfNat m) : t = u := by
  obtain ⟨htT, hcomp⟩ := ZFSet.mem_sep.mp ht
  obtain ⟨_, _, htf⟩ := mem_finSeqs.mp (hT.subset_finSeqs htT)
  obtain ⟨_, _, huf⟩ := mem_finSeqs.mp (hT.subset_finSeqs hu)
  have hsub_eq : ∀ {a b : ZFSet.{u}}, IsFunction a → IsFunction b →
      dom a = dom b → a ⊆ b → a = b := by
    intro a b ha hb hd hab
    ext z; constructor
    · exact fun hz ↦ hab hz
    · intro hz
      obtain ⟨x, y, rfl⟩ := hb.1 z hz
      have hx : x ∈ dom a := hd ▸ mem_dom.mpr ⟨y, hz⟩
      obtain ⟨y', hy'⟩ := mem_dom.mp hx
      have heq := hb.2 x y' y (hab hy') hz
      exact heq ▸ hy'
  rcases hcomp with htu | hut
  · exact hsub_eq (isFunction_of_isFunc htf) (isFunction_of_isFunc huf)
      (hdomt.trans hdomu.symm) htu
  · exact (hsub_eq (isFunction_of_isFunc huf) (isFunction_of_isFunc htf)
      (hdomu.trans hdomt.symm) hut).symm

/-! ### Bit forcing on `extraZero c n` -/

/-- Condition `p ∈ (extraZero c n).P` forces bit `j` of the `i`-th generic
Sacks real to equal `b`. -/
def bitForced (p i j b : ZFSet.{u}) : Prop :=
  ∀ t ∈ apply p i, ∀ b' ∈ zfNat.{u} 2, ZFSet.pair j b' ∈ t → b' = b

/-- `bitForced` is monotone under condition refinement. -/
theorem bitForced_mono (c : Construction M.carrier) (hle : (extraZero c n).Le q p)
    (hi : i ∈ zfNat n) (hf : bitForced p i j b) : bitForced q i j b :=
  fun t ht b' hb' hmem ↦ hf t ((c.forest.le_iff.mp hle).2.2 i hi ht) b' hb' hmem

/-- `bitForced` agrees with any node `u` defining a cone `sacksSubtree T u`. -/
theorem bitForced_subtree (hT : IsSacksTree M.carrier T) (hu : u ∈ T)
    (hjb : ZFSet.pair j b ∈ u) :
    ∀ t ∈ sacksSubtree T u, ∀ b' ∈ zfNat.{u} 2, ZFSet.pair j b' ∈ t → b' = b := by
  intro t ht b' _ hpair
  obtain ⟨htT, hcomp⟩ := ZFSet.mem_sep.mp ht
  obtain ⟨_, _, htf⟩ := mem_finSeqs.mp (hT.subset_finSeqs htT)
  obtain ⟨_, _, huf⟩ := mem_finSeqs.mp (hT.subset_finSeqs hu)
  rcases hcomp with htu | hut
  · exact (isFunction_of_isFunc huf).2 j b' b (htu hpair) hjb
  · exact (isFunction_of_isFunc htf).2 j b' b hpair (hut hjb)

/-- Replacing coordinate `i` of `p ∈ (extraZero c n).P` with a subtree `S ∈ c.J`
refines `p`. -/
theorem updateCoord_le (c : Construction M.carrier) (hp : p ∈ (extraZero c n).P)
    {i₀ : Fin n} {S : ZFSet.{u}} (hS : S ∈ c.J) (hsub : S ⊆ apply p (zfNat i₀.val)) :
    let q := zfFinSeq n fun i ↦ if i = i₀ then S else apply p (zfNat i.val)
    q ∈ (extraZero c n).P ∧ (extraZero c n).Le q p ∧
      apply q (zfNat i₀.val) = S := by
  have hpf := c.forest.mem_power.mp hp
  let q := zfFinSeq n fun i ↦ if i = i₀ then S else apply p (zfNat i.val)
  have hqf : ZFSet.IsFunc (zfNat n) c.J q := tuple_func fun i ↦ by
    split_ifs
    · exact hS
    · exact apply_mem_codomain hpf (index_mem i)
  have hqP : q ∈ (extraZero c n).P := c.forest.mem_power.mpr hqf
  refine ⟨hqP, c.forest.le_iff.mpr ⟨hqf, hpf, fun i hi ↦ ?_⟩, ?_⟩
  · obtain ⟨j, rfl⟩ := index_cases hi
    change apply (zfFinSeq n fun m : Fin n ↦ if m = i₀ then S else apply p (zfNat m.val))
      (zfNat j.val) ⊆ _
    rw [tuple_apply]
    split_ifs with hji
    · subst hji; exact hsub
    · exact fun _ h ↦ h
  · change apply (zfFinSeq n fun m : Fin n ↦ if m = i₀ then S else apply p (zfNat m.val))
      (zfNat i₀.val) = S
    rw [tuple_apply]
    simp

/-- Helper: for `p ∈ J^n`, `i ∈ zfNat n`, `m : ℕ`, there is `q ≤ p` whose
`i`-th tree is a cone at a node `u` of length `m`. -/
theorem exists_cone_ext (c : Construction M.carrier) (hp : p ∈ (extraZero c n).P)
    (hi : i ∈ zfNat n) (m : ℕ) :
    ∃ q ∈ (extraZero c n).P, (extraZero c n).Le q p ∧
      ∃ u ∈ apply p i, dom u = zfNat m ∧ apply q i = sacksSubtree (apply p i) u := by
  obtain ⟨i₀, rfl⟩ := index_cases hi
  have hpf := c.forest.mem_power.mp hp
  have hTi_J : apply p (zfNat i₀.val) ∈ c.J := apply_mem_codomain hpf hi
  have hTi : IsSacksTree M.carrier (apply p (zfNat i₀.val)) := c.forest.tree hTi_J
  obtain ⟨u, hu, hdomu⟩ := exists_len_of_sacksTree hTi m
  have hsubJ : sacksSubtree (apply p (zfNat i₀.val)) u ∈ c.J := c.forest.cone _ hTi_J u hu
  obtain ⟨hqP, hqp, hqeq⟩ := updateCoord_le c hp hsubJ ZFSet.sep_subset
  exact ⟨_, hqP, hqp, u, hu, hdomu, hqeq⟩

/-- Definability of `fun p j b ↦ bitForced p i j b` for fixed `i ∈ M.carrier`. -/
private theorem def_bitForced (hi : i ∈ M.carrier) :
    Definable3 M.carrier (fun p j b ↦ bitForced p i j b) := by
  have h2m : zfNat.{u} 2 ∈ M.carrier := trans omega_mem (zfNat_mem_omega 2)
  change Definable3 M.carrier fun p j b ↦
    ∀ t ∈ apply p i, ∀ b' ∈ zfNat.{u} 2, ZFSet.pair j b' ∈ t → b' = b
  zfdef [CaptureVertices.def_app, CaptureVertices.app_mem]

/-! ### Canonical Sacks coordinate and tuple names -/

/-- Canonical `(extraZero c n).P`-name for the `i`-th generic Sacks real. -/
def sacksCoordName (c : Construction M.carrier) (n : ℕ) (i : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep
    (fun σ p ↦ ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2,
      σ = check (extraZero c n).one (ZFSet.pair j b) ∧ bitForced p i j b)
    (ZFSet.range fun z : ZFSet.prod ZFSet.omega.{u} (zfNat.{u} 2) ↦
      check (extraZero c n).one z.val)
    (extraZero c n).P

/-- The set of check names for pairs in `ω × 2` belongs to `M.carrier`. -/
private theorem checkPairs_mem (c : Construction M.carrier) (n : ℕ) :
    (ZFSet.range fun z : ZFSet.prod ZFSet.omega.{u} (zfNat.{u} 2) ↦
      check (extraZero c n).one z.val) ∈ M.carrier := by
  have h1 := (extraZero c n).one_mem
  have h2m : zfNat.{u} 2 ∈ M.carrier := trans omega_mem (zfNat_mem_omega 2)
  have hprod : ZFSet.prod ZFSet.omega.{u} (zfNat.{u} 2) ∈ M.carrier := prod_mem omega_mem h2m
  have hd : Definable2 M.carrier fun z y ↦ y = check (extraZero c n).one z :=
    definable2_check h1
  obtain ⟨S, hSm, hS⟩ := replacement_of_definable hd hprod
    fun z hz ↦ ⟨check (extraZero c n).one z, ⟨check_mem h1 (trans hprod hz), rfl⟩,
      fun _ h ↦ h.2⟩
  have heq : (ZFSet.range fun z : ZFSet.prod ZFSet.omega.{u} (zfNat.{u} 2) ↦
      check (extraZero c n).one z.val) = S := by
    ext y; rw [ZFSet.mem_range]
    exact ⟨fun ⟨⟨z, hz⟩, hy⟩ ↦ (hS y).mpr ⟨by rw [← hy]; exact check_mem h1 (trans hprod hz),
        z, hz, hy.symm⟩,
      fun hy ↦ let ⟨_, z, hz, h⟩ := (hS y).mp hy; ⟨⟨z, hz⟩, h.symm⟩⟩
  rw [heq]; exact hSm

/-- Membership in `sacksCoordName`. -/
theorem mem_sacksCoordName (c : Construction M.carrier) (n : ℕ) {i z : ZFSet.{u}} :
    z ∈ sacksCoordName c n i ↔
      ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2, ∃ p ∈ (extraZero c n).P,
        bitForced p i j b ∧ z = ZFSet.pair (check (extraZero c n).one (ZFSet.pair j b)) p := by
  rw [sacksCoordName, ZFSet.mem_pairSep]
  constructor
  · rintro ⟨σ, -, p, hp, rfl, j, hj, b, hb, rfl, hbf⟩
    exact ⟨j, hj, b, hb, p, hp, hbf, rfl⟩
  · rintro ⟨j, hj, b, hb, p, hp, hbf, rfl⟩
    refine ⟨check (extraZero c n).one (ZFSet.pair j b), ?_, p, hp, rfl, j, hj, b, hb, rfl, hbf⟩
    exact ZFSet.mem_range.mpr ⟨⟨ZFSet.pair j b, ZFSet.pair_mem_prod.mpr ⟨hj, hb⟩⟩, rfl⟩

/-- `sacksCoordName c n i` belongs to `M.carrier`. -/
theorem sacksCoordName_mem (c : Construction M.carrier) (n : ℕ) (hi : i ∈ M.carrier) :
    sacksCoordName c n i ∈ M.carrier := by
  have h1 := (extraZero c n).one_mem
  have hω := omega_mem (M := M.carrier)
  have h2m : zfNat.{u} 2 ∈ M.carrier := trans omega_mem (zfNat_mem_omega 2)
  have hR := checkPairs_mem c n
  have hdef : Definable2 M.carrier fun σ p ↦
      ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2,
        σ = check (extraZero c n).one (ZFSet.pair j b) ∧ bitForced p i j b := by
    have hch := definable2_check (M := M.carrier) h1
    have hbf := def_bitForced hi
    zfdef [hch, hbf]
  exact pairSep_mem hdef hR (extraZero c n).P_mem

/-- `sacksCoordName c n i` is a valid `(extraZero c n).P`-name. -/
theorem sacksCoordName_isName (c : Construction M.carrier) (n : ℕ) (i : ZFSet.{u}) :
    IsName (extraZero c n).P (sacksCoordName c n i) := by
  rw [isName_iff]
  intro z hz
  obtain ⟨j, -, b, -, p, hp, -, rfl⟩ := (mem_sacksCoordName c n).mp hz
  exact ⟨_, p, rfl, hp, isName_check (extraZero c n).one_mem_P _⟩

/-- Evaluating `sacksCoordName c n i` at a generic `G` yields a Cantor real in `M[G]`. -/
theorem sacksCoordName_val_mem_cantor (c : Construction M.carrier)
    (hG : IsGeneric (extraZero c n) G) (hi : i ∈ zfNat n) :
    val G (sacksCoordName c n i) ∈ cantorRealsIn (M.extend (extraZero c n) hG).carrier := by
  have him : i ∈ M.carrier :=
    trans (trans omega_mem (zfNat_mem_omega n)) hi
  have hval_mem : val G (sacksCoordName c n i) ∈ (M.extend (extraZero c n) hG).carrier :=
    ⟨sacksCoordName c n i, sacksCoordName_mem c n him, sacksCoordName_isName c n i, rfl⟩
  refine mem_cantorRealsIn.mpr ⟨hval_mem, ?_, ?_⟩
  · intro z hz
    obtain ⟨σ, p, hσp, -, rfl⟩ := Forcing.mem_val.mp hz
    obtain ⟨j, hj, b, hb, p', hp', hbf', hpair⟩ := (mem_sacksCoordName c n).mp hσp
    have hσeq : σ = check (extraZero c n).one (ZFSet.pair j b) := (ZFSet.pair_inj.mp hpair).1
    rw [hσeq, val_check hG.one_mem]
    exact ZFSet.pair_mem_prod.mpr ⟨hj, hb⟩
  · intro j hj
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hj
    let D := ZFSet.sep (fun p ↦ ∃ b ∈ zfNat.{u} 2, bitForced p i (zfNat m) b) (extraZero c n).P
    have h2m : zfNat.{u} 2 ∈ M.carrier := trans omega_mem (zfNat_mem_omega 2)
    have hjm : zfNat.{u} m ∈ M.carrier := trans omega_mem (zfNat_mem_omega m)
    have hDm : D ∈ M.carrier :=
      sep_mem_of_definable (by zfdef [def_bitForced him]) (extraZero c n).P_mem
    have hDdense : (extraZero c n).IsDense D := by
      intro p hp
      obtain ⟨q, hqP, hqp, u, hu, hdomu, hqeq⟩ := exists_cone_ext c hp hi (m + 1)
      have hTi : IsSacksTree M.carrier (apply p i) :=
        c.forest.tree (apply_mem_codomain (c.forest.mem_power.mp hp) hi)
      have hjm_dom : zfNat.{u} m ∈ dom u := by
        rw [hdomu]; exact mem_zfNat_nat_iff.mpr ⟨m, Nat.lt_succ_self m, rfl⟩
      obtain ⟨b, hb_u⟩ := mem_dom.mp hjm_dom
      have hb_2 : b ∈ zfNat.{u} 2 := by
        obtain ⟨_, _, huf⟩ := mem_finSeqs.mp (hTi.2.1 hu)
        exact (ZFSet.pair_mem_prod.mp (huf.1 hb_u)).2
      refine ⟨q, ZFSet.mem_sep.mpr ⟨hqP, b, hb_2, ?_⟩, hqp⟩
      intro t ht b' hb' hpair
      rw [hqeq] at ht
      exact bitForced_subtree hTi hu hb_u t ht b' hb' hpair
    obtain ⟨p, hpG, hpD⟩ := hG.meets_dense D hDm hDdense
    obtain ⟨hpP, b, hb2, hbf⟩ := ZFSet.mem_sep.mp hpD
    refine ⟨b, ?_, ?_⟩
    · refine Forcing.mem_val.mpr ⟨check (extraZero c n).one (ZFSet.pair (zfNat m) b), p,
        (mem_sacksCoordName c n).mpr ⟨zfNat m, hj, b, hb2, p, hpP, hbf, rfl⟩,
        hpG, val_check hG.one_mem _⟩
    · intro b' hb'
      obtain ⟨σ, q, hσq, hqG, heq⟩ := Forcing.mem_val.mp hb'
      obtain ⟨j', hj', b'', hb'', q', hq', hbf', hpair⟩ := (mem_sacksCoordName c n).mp hσq
      have hσeq : σ = check (extraZero c n).one (ZFSet.pair j' b'') := (ZFSet.pair_inj.mp hpair).1
      have hqeq : q = q' := (ZFSet.pair_inj.mp hpair).2
      rw [hσeq, val_check hG.one_mem] at heq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      obtain ⟨r, hrG, hrp, hrq⟩ := hG.directed hpG hqG
      have hTi_r : IsSacksTree M.carrier (apply r i) :=
        c.forest.tree (apply_mem_codomain (c.forest.mem_power.mp (hG.subset hrG)) hi)
      obtain ⟨t, ht, hdomt⟩ := exists_len_of_sacksTree hTi_r (m + 1)
      have hjm_t : zfNat.{u} m ∈ dom t := by
        rw [hdomt]; exact mem_zfNat_nat_iff.mpr ⟨m, Nat.lt_succ_self m, rfl⟩
      obtain ⟨b₀, hb₀_t⟩ := mem_dom.mp hjm_t
      have hb₀_2 : b₀ ∈ zfNat.{u} 2 := by
        obtain ⟨_, _, htf⟩ := mem_finSeqs.mp (hTi_r.2.1 ht)
        exact (ZFSet.pair_mem_prod.mp (htf.1 hb₀_t)).2
      have e1 : b₀ = b := bitForced_mono c hrp hi hbf t ht b₀ hb₀_2 hb₀_t
      have e2 : b₀ = b'' := bitForced_mono c hrq hi (hqeq ▸ hbf') t ht b₀ hb₀_2 hb₀_t
      exact e2.symm.trans e1

/-- For every `p ∈ G` and `i ∈ zfNat n`, the `i`-th generic Sacks real lies in
the closed body `[apply p i]`. -/
theorem inTreeBody_of_generic (c : Construction M.carrier)
    (hG : IsGeneric (extraZero c n) G) (hi : i ∈ zfNat n) (hp : p ∈ G) :
    InTreeBody (val G (sacksCoordName c n i)) (apply p i) := by
  intro s hs hsub
  obtain ⟨m_z, hm_z, hsf⟩ := mem_finSeqs.mp hs
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm_z
  have hdoms : dom s = zfNat m := dom_eq_of_isFunc hsf
  have hval_c := mem_cantorRealsIn.mp (sacksCoordName_val_mem_cantor c hG hi)
  let D := ZFSet.sep
    (fun q ↦ ∃ u ∈ apply q i, dom u = zfNat m ∧
      ∀ t ∈ apply q i, dom t = zfNat m → t = u)
    (extraZero c n).P
  have hdom_def : Definable2 M.carrier fun a b ↦ a = dom b := by
    have h1 : Definable2 M.carrier fun a b ↦
        ∀ x ∈ M.carrier, x ∈ a ↔ ∃ w ∈ b, ∃ u ∈ w, ∃ y ∈ u, ZFSet.pair x y ∈ b := by
      zfdef
    exact h1.of_iff fun ρ hρ ↦ by
      constructor
      · intro hall; ext x; constructor
        · intro hx
          have hxm : x ∈ M.carrier := TransitiveModel.trans (hρ 0) hx
          obtain ⟨_, _, _, _, y, _, hxy⟩ := (hall x hxm).mp hx
          exact mem_dom.mpr ⟨y, hxy⟩
        · intro hx
          obtain ⟨y, hy⟩ := mem_dom.mp hx
          have hpm : ZFSet.pair x y ∈ M.carrier := TransitiveModel.trans (hρ 1) hy
          have hu_mem : ({x, y} : ZFSet.{u}) ∈ ZFSet.pair x y := by
            unfold ZFSet.pair
            exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)
          have hxm : x ∈ M.carrier :=
            TransitiveModel.trans (TransitiveModel.trans hpm hu_mem) (ZFSet.mem_pair.mpr (.inl rfl))
          have hym : y ∈ ({x, y} : ZFSet.{u}) := ZFSet.mem_pair.mpr (.inr rfl)
          exact (hall x hxm).mpr ⟨ZFSet.pair x y, hy, {x, y}, hu_mem, y, hym, hy⟩
      · rintro he x hxm
        rw [he, mem_dom]
        refine ⟨fun ⟨y, hy⟩ ↦ ?_, fun ⟨_, _, _, _, y, _, hxy⟩ ↦ ⟨y, hxy⟩⟩
        have hu_mem : ({x, y} : ZFSet.{u}) ∈ ZFSet.pair x y := by
          unfold ZFSet.pair
          exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)
        exact ⟨ZFSet.pair x y, hy, ({x, y} : ZFSet.{u}), hu_mem, y,
          ZFSet.mem_pair.mpr (.inr rfl), hy⟩
  have hDm : D ∈ M.carrier := by
    have hmm : zfNat.{u} m ∈ M.carrier := trans omega_mem (zfNat_mem_omega m)
    have hdom_m : ∀ x ∈ M.carrier, dom x ∈ M.carrier := fun _ hx ↦ dom_mem hx
    have hDdef : Definable1 M.carrier fun q ↦
        ∃ u ∈ apply q i, dom u = zfNat m ∧
          ∀ t ∈ apply q i, dom t = zfNat m → t = u := by
      have hi_m : i ∈ M.carrier :=
        TransitiveModel.trans (TransitiveModel.trans omega_mem (zfNat_mem_omega n)) hi
      have hPm := (extraZero c n).P_mem
      have happ_def := CaptureVertices.def_app (V := M.carrier)
      have happ_m := CaptureVertices.app_mem (V := M.carrier)
      zfdef [happ_def, happ_m, hdom_def, hdom_m]
    exact sep_mem_of_definable hDdef (extraZero c n).P_mem
  have hDdense : (extraZero c n).IsDense D := by
    intro q hq
    obtain ⟨r, hrP, hrq, u, hu, hdomu, hreq⟩ := exists_cone_ext c hq hi m
    have hTq : IsSacksTree M.carrier (apply q i) :=
      c.forest.tree (apply_mem_codomain (c.forest.mem_power.mp hq) hi)
    refine ⟨r, ZFSet.mem_sep.mpr ⟨hrP, u, ?_, hdomu, fun t ht hdomt ↦ ?_⟩, hrq⟩
    · rw [hreq]
      exact ZFSet.mem_sep.mpr ⟨hu, Or.inl (fun _ h ↦ h)⟩
    · rw [hreq] at ht
      exact mem_sacksSubtree_eq_of_dom hTq hu hdomu ht hdomt
  obtain ⟨q, hqG, hqD⟩ := hG.meets_dense D hDm hDdense
  obtain ⟨r, hrG, hrp, hrq⟩ := hG.directed hp hqG
  obtain ⟨-, u, -, hdomu, huniq⟩ := ZFSet.mem_sep.mp hqD
  have hTr : IsSacksTree M.carrier (apply r i) :=
    c.forest.tree (apply_mem_codomain (c.forest.mem_power.mp (hG.subset hrG)) hi)
  obtain ⟨t, htr, hdomt⟩ := exists_len_of_sacksTree hTr m
  have htq : t ∈ apply q i := (c.forest.le_iff.mp hrq).2.2 i hi htr
  have htu : t = u := huniq t htq hdomt
  subst htu
  -- Every bit of `t` is forced by `r`, hence lies in `val G (sacksCoordName c n i)`.
  have ht_sub_x : t ⊆ val G (sacksCoordName c n i) := by
    intro z hz
    obtain ⟨_, _, htf⟩ := mem_finSeqs.mp (hTr.subset_finSeqs htr)
    obtain ⟨j, -, b, -, rfl⟩ := ZFSet.mem_prod.mp (htf.1 hz)
    have hjb_dom : j ∈ dom t := mem_dom.mpr ⟨b, hz⟩
    rw [hdomt] at hjb_dom
    have hjo : j ∈ ZFSet.omega.{u} :=
      mem_omega_iff.mpr ⟨(mem_zfNat_nat_iff.mp hjb_dom).choose,
        (mem_zfNat_nat_iff.mp hjb_dom).choose_spec.2⟩
    have hb2 : b ∈ zfNat.{u} 2 := by
      obtain ⟨_, _, htrf⟩ := mem_finSeqs.mp (hTr.2.1 htr)
      exact (ZFSet.pair_mem_prod.mp (htrf.1 hz)).2
    have hbf : bitForced r i j b := by
      intro t' ht' b' _ hpair'
      have ht'q : t' ∈ apply q i := (c.forest.le_iff.mp hrq).2.2 i hi ht'
      have ht'T : IsSacksTree M.carrier (apply q i) :=
        c.forest.tree (apply_mem_codomain (c.forest.mem_power.mp (hG.subset hqG)) hi)
      obtain ⟨mt', hmt', ht'f⟩ := mem_finSeqs.mp (ht'T.subset_finSeqs ht'q)
      obtain ⟨nt', rfl⟩ := mem_omega_iff.mp hmt'
      have hdomt' := dom_eq_of_isFunc ht'f
      by_cases hle : m ≤ nt'
      · have hsub_m : zfNat.{u} m ⊆ zfNat nt' := by
          intro x hx; obtain ⟨a, ha, rfl⟩ := mem_zfNat_nat_iff.mp hx
          exact mem_zfNat_nat_iff.mpr ⟨a, by omega, rfl⟩
        let t'' := restrict t' (zfNat m)
        have ht''f : ZFSet.IsFunc (zfNat m) ZFSet.omega.{u} t'' :=
          ⟨fun w hw ↦ by
              obtain ⟨hwm, a, ha, y, rfl⟩ := mem_restrict.mp hw
              exact ZFSet.pair_mem_prod.mpr ⟨ha, (ZFSet.pair_mem_prod.mp (ht'f.1 hwm)).2⟩,
            fun a ha ↦ by
              obtain ⟨y, hy, hu⟩ := ht'f.2 a (hsub_m ha)
              exact ⟨y, pair_mem_restrict.mpr ⟨hy, ha⟩,
                fun y' hy' ↦ hu y' (pair_mem_restrict.mp hy').1⟩⟩
        have ht''_mem : t'' ∈ apply q i :=
          ht'T.prefix_mem ht'q (mem_finSeqs.mpr ⟨zfNat m, zfNat_mem_omega m, ht''f⟩)
            (fun w hw ↦ (mem_restrict.mp hw).1)
        have heq : t'' = t := huniq t'' ht''_mem (dom_eq_of_isFunc ht''f)
        have hpair_t : ZFSet.pair j b' ∈ t := by
          rw [← heq]
          exact pair_mem_restrict.mpr ⟨hpair', hjb_dom⟩
        exact (isFunction_of_isFunc htf).2 j b' b hpair_t hz
      · obtain ⟨t_ext, ht_ext, ht'_ext, hdom_ext⟩ :=
          exists_ext_len_of_sacksTree hTr m t' ht' nt' (by omega) hdomt'
        have ht_ext_eq : t_ext = t :=
          huniq t_ext ((c.forest.le_iff.mp hrq).2.2 i hi ht_ext) hdom_ext
        exact (isFunction_of_isFunc htf).2 j b' b (ht_ext_eq ▸ ht'_ext hpair') hz
    exact Forcing.mem_val.mpr ⟨check (extraZero c n).one (ZFSet.pair j b), r,
      (mem_sacksCoordName c n).mpr ⟨j, hjo, b, hb2, r, hG.subset hrG, hbf, rfl⟩,
      hrG, val_check hG.one_mem _⟩
  -- Since `t ⊆ x_i`, `s ⊆ x_i`, and `dom t = dom s = zfNat m`, we get `s = t`.
  have hst : s = t := by
    obtain ⟨_, _, htf⟩ := mem_finSeqs.mp (hTr.subset_finSeqs htr)
    ext z; constructor
    · intro hz
      obtain ⟨j, -, b, -, rfl⟩ := ZFSet.mem_prod.mp (hsf.1 hz)
      have hj_t : j ∈ dom t := hdomt ▸ hdoms ▸ mem_dom.mpr ⟨b, hz⟩
      obtain ⟨b', hb'⟩ := mem_dom.mp hj_t
      have heq := (isFunction_of_isFunc hval_c.2).2 j b b' (hsub hz) (ht_sub_x hb')
      exact heq ▸ hb'
    · intro hz
      obtain ⟨j, -, b, -, rfl⟩ := ZFSet.mem_prod.mp (htf.1 hz)
      have hj_s : j ∈ dom s := hdoms ▸ hdomt ▸ mem_dom.mpr ⟨b, hz⟩
      obtain ⟨b', hb'⟩ := mem_dom.mp hj_s
      have heq := (isFunction_of_isFunc hval_c.2).2 j b b' (ht_sub_x hz) (hsub hb')
      exact heq ▸ hb'
  rw [hst]
  exact (c.forest.le_iff.mp hrp).2.2 i hi htr

/-- Canonical `(extraZero c n).P`-name for the generic `n`-tuple of Sacks reals. -/
def sacksTupleName (c : Construction M.carrier) (n : ℕ) : ZFSet.{u} :=
  ZFSet.range fun i : zfNat.{u} n ↦
    ZFSet.pair (opairName (extraZero c n).one (check (extraZero c n).one i.val)
      (sacksCoordName c n i.val)) (extraZero c n).one

/-- `sacksTupleName c n` belongs to `M.carrier`. -/
theorem sacksTupleName_mem (c : Construction M.carrier) (n : ℕ) :
    sacksTupleName c n ∈ M.carrier := by
  have h1 := (extraZero c n).one_mem
  have hn := trans (M := M.carrier) omega_mem (zfNat_mem_omega n)
  have he : ∀ i : zfNat.{u} n,
      ZFSet.pair (opairName (extraZero c n).one (check (extraZero c n).one i.val)
        (sacksCoordName c n i.val)) (extraZero c n).one ∈ M.carrier :=
    fun i ↦ pair_mem (opairName_mem h1 (check_mem h1 (trans hn i.property))
      (sacksCoordName_mem c n (trans hn i.property))) h1
  induction n with
  | zero =>
    have hemp : sacksTupleName c 0 = ∅ := by
      ext z; rw [sacksTupleName, ZFSet.mem_range]
      exact ⟨fun ⟨⟨i, hi⟩, _⟩ ↦ (ZFSet.notMem_empty i (by simp [zfNat] at hi)).elim,
        fun hz ↦ (ZFSet.notMem_empty z hz).elim⟩
    rw [hemp]; exact empty_mem M.carrier
  | succ m _ =>
    have hfin : ∀ k : ℕ, k ≤ m + 1 →
        (ZFSet.range fun i : Fin k ↦
          ZFSet.pair (opairName (extraZero c (m + 1)).one
            (check (extraZero c (m + 1)).one (zfNat i.val))
            (sacksCoordName c (m + 1) (zfNat i.val)))
            (extraZero c (m + 1)).one) ∈ M.carrier := by
      intro k hk
      induction k with
      | zero =>
        have hemp : (ZFSet.range fun i : Fin 0 ↦
            ZFSet.pair (opairName (extraZero c (m + 1)).one
              (check (extraZero c (m + 1)).one (zfNat i.val))
              (sacksCoordName c (m + 1) (zfNat i.val)))
              (extraZero c (m + 1)).one) = ∅ := by
          ext z; rw [ZFSet.mem_range]
          exact ⟨fun ⟨i, _⟩ ↦ i.elim0, fun hz ↦ (ZFSet.notMem_empty z hz).elim⟩
        rw [hemp]; exact empty_mem M.carrier
      | succ r ihr =>
        have hlast_m : zfNat.{u} r ∈ zfNat (m + 1) :=
          mem_zfNat_nat_iff.mpr ⟨r, by omega, rfl⟩
        have hlast := he ⟨zfNat r, hlast_m⟩
        have heq : (ZFSet.range fun i : Fin (r + 1) ↦
            ZFSet.pair (opairName (extraZero c (m + 1)).one
              (check (extraZero c (m + 1)).one (zfNat i.val))
              (sacksCoordName c (m + 1) (zfNat i.val)))
              (extraZero c (m + 1)).one) =
          insert (ZFSet.pair (opairName (extraZero c (m + 1)).one
            (check (extraZero c (m + 1)).one (zfNat r))
            (sacksCoordName c (m + 1) (zfNat r)))
            (extraZero c (m + 1)).one)
            (ZFSet.range fun i : Fin r ↦
              ZFSet.pair (opairName (extraZero c (m + 1)).one
                (check (extraZero c (m + 1)).one (zfNat i.val))
                (sacksCoordName c (m + 1) (zfNat i.val)))
                (extraZero c (m + 1)).one) := by
          ext z; simp only [ZFSet.mem_range, ZFSet.mem_insert_iff]
          constructor
          · rintro ⟨i, rfl⟩
            by_cases h : i.val = r
            · left; simp [h]
            · right; exact ⟨⟨i.val, by omega⟩, rfl⟩
          · rintro (rfl | ⟨i, rfl⟩)
            · exact ⟨⟨r, Nat.lt_succ_self r⟩, rfl⟩
            · exact ⟨⟨i.val, by omega⟩, rfl⟩
        rw [heq]; exact insert_mem hlast (ihr (by omega))
    have heq : sacksTupleName c (m + 1) =
        ZFSet.range fun i : Fin (m + 1) ↦
          ZFSet.pair (opairName (extraZero c (m + 1)).one
            (check (extraZero c (m + 1)).one (zfNat i.val))
            (sacksCoordName c (m + 1) (zfNat i.val)))
            (extraZero c (m + 1)).one := by
      ext z; simp only [sacksTupleName, ZFSet.mem_range]
      constructor
      · rintro ⟨⟨i, hi⟩, rfl⟩
        obtain ⟨j, rfl⟩ := index_cases hi
        exact ⟨j, rfl⟩
      · rintro ⟨j, rfl⟩
        exact ⟨⟨zfNat j.val, index_mem j⟩, rfl⟩
    rw [heq]; exact hfin (m + 1) (le_refl _)

/-- `sacksTupleName c n` is a valid `(extraZero c n).P`-name. -/
theorem sacksTupleName_isName (c : Construction M.carrier) (n : ℕ) :
    IsName (extraZero c n).P (sacksTupleName c n) := by
  rw [isName_iff]
  intro z hz
  obtain ⟨⟨i, _⟩, rfl⟩ := ZFSet.mem_range.mp hz
  exact ⟨_, (extraZero c n).one, rfl, (extraZero c n).one_mem_P,
    opairName_isName (extraZero c n).one_mem_P
      (isName_check (extraZero c n).one_mem_P i)
      (sacksCoordName_isName c n i)⟩

/-- Exact membership characterization of `val G (sacksTupleName c n)`. -/
theorem mem_val_sacksTupleName (c : Construction M.carrier)
    (hG : IsGeneric (extraZero c n) G) {z : ZFSet.{u}} :
    z ∈ val G (sacksTupleName c n) ↔
      ∃ i ∈ zfNat n, z = ZFSet.pair i (val G (sacksCoordName c n i)) := by
  rw [Forcing.mem_val]
  constructor
  · rintro ⟨σ, p, hσp, -, rfl⟩
    obtain ⟨⟨i, hi⟩, hpair⟩ := ZFSet.mem_range.mp hσp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
    refine ⟨i, hi, ?_⟩
    rw [val_opairName hG.one_mem, val_check hG.one_mem]
  · rintro ⟨i, hi, rfl⟩
    refine ⟨opairName (extraZero c n).one (check (extraZero c n).one i) (sacksCoordName c n i),
      (extraZero c n).one, ZFSet.mem_range.mpr ⟨⟨i, hi⟩, rfl⟩, hG.one_mem, ?_⟩
    rw [val_opairName hG.one_mem, val_check hG.one_mem]

/-- `val G (sacksTupleName c n)` belongs to `tuples M[G] (cantorRealsIn M[G]) (zfNat n)`. -/
theorem sacksTupleName_mem_tuples (c : Construction M.carrier)
    (hG : IsGeneric (extraZero c n) G) :
    val G (sacksTupleName c n) ∈
      tuples (M.extend (extraZero c n) hG).carrier
        (cantorRealsIn (M.extend (extraZero c n) hG).carrier) (zfNat n) := by
  refine (mem_tuples cantorRealsIn_mem (zfNat_mem_omega n)).mpr ⟨?_, ?_⟩
  · intro z hz
    obtain ⟨i, hi, rfl⟩ := (mem_val_sacksTupleName c hG).mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hi, sacksCoordName_val_mem_cantor c hG hi⟩
  · intro i hi
    refine ⟨val G (sacksCoordName c n i),
      (mem_val_sacksTupleName c hG).mpr ⟨i, hi, rfl⟩, fun y hy ↦ ?_⟩
    obtain ⟨i', -, hpair⟩ := (mem_val_sacksTupleName c hG).mp hy
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
    rfl

/-- Applying `val G (sacksTupleName c n)` at coordinate `i ∈ zfNat n` recovers
`val G (sacksCoordName c n i)`. -/
theorem apply_val_sacksTupleName (c : Construction M.carrier)
    (hG : IsGeneric (extraZero c n) G) (hi : i ∈ zfNat n) :
    apply (val G (sacksTupleName c n)) i = val G (sacksCoordName c n i) :=
  apply_eq_of_mem
    (isFunction_of_isFunc ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega n)).mp
      (sacksTupleName_mem_tuples c hG)))
    ((mem_val_sacksTupleName c hG).mpr ⟨i, hi, rfl⟩)

/-- Forgetting the last `k` coordinates of `val G (sacksTupleName c (n + k))`
equals evaluating `sacksTupleName c n` at `projImage (extraZero c n) (forgetZero c n k) G`. -/
theorem sacksTupleName_dropLast (c : Construction M.carrier) (n k : ℕ)
    (hG : IsGeneric (extraZero c (n + k)) G) :
    dropLast n (val G (sacksTupleName c (n + k))) =
      val (projImage (extraZero c n) (forgetZero c n k) G) (sacksTupleName c n) := by
  let hπ := hasProjection_extraZero c n k
  have hG₀ : IsGeneric (extraZero c n) (projImage (extraZero c n) (forgetZero c n k) G) :=
    projImage_generic hπ hG
  have hcoord : ∀ i ∈ zfNat n,
      val G (sacksCoordName c (n + k) i) =
        val (projImage (extraZero c n) (forgetZero c n k) G) (sacksCoordName c n i) := by
    intro i hi
    ext z
    rw [Forcing.mem_val, Forcing.mem_val]
    constructor
    · rintro ⟨σ, p, hσp, hpG, rfl⟩
      obtain ⟨j, hj, b, hb, p', hp'P, hbf, hpair⟩ := (mem_sacksCoordName c (n + k)).mp hσp
      obtain ⟨hσeq, hpeq⟩ := ZFSet.pair_inj.mp hpair
      rw [hσeq, val_check hG.one_mem]
      subst hpeq
      let p₀ := apply (forgetZero c n k) p
      have hp₀G : p₀ ∈ projImage (extraZero c n) (forgetZero c n k) G :=
        ⟨apply_mem_codomain hπ.func hp'P, p, hpG, (extraZero c n).le_refl _
          (apply_mem_codomain hπ.func hp'P)⟩
      have hbf₀ : bitForced p₀ i j b := by
        change bitForced (apply (forgetZero c n k) p) i j b
        rw [apply_forgetZero c hp'P]
        unfold bitForced at hbf ⊢
        rwa [apply_dropLast (c.forest.mem_power.mp hp'P) hi]
      exact ⟨check (extraZero c n).one (ZFSet.pair j b), p₀,
        (mem_sacksCoordName c n).mpr ⟨j, hj, b, hb, p₀, apply_mem_codomain hπ.func hp'P, hbf₀, rfl⟩,
        hp₀G, val_check hG₀.one_mem _⟩
    · rintro ⟨σ, p₀, hσp₀, hp₀G, rfl⟩
      obtain ⟨j, hj, b, hb, p₀', hp₀', hbf₀, hpair⟩ := (mem_sacksCoordName c n).mp hσp₀
      have hσeq : σ = check (extraZero c n).one (ZFSet.pair j b) := (ZFSet.pair_inj.mp hpair).1
      have hp₀eq : p₀ = p₀' := (ZFSet.pair_inj.mp hpair).2
      rw [hσeq, val_check hG₀.one_mem]
      obtain ⟨-, p, hpG, hle⟩ := hp₀G
      have hpP : p ∈ (extraZero c (n + k)).P := hG.subset hpG
      have hbf : bitForced p i j b := by
        have h1 : bitForced (apply (forgetZero c n k) p) i j b :=
          bitForced_mono c hle hi (hp₀eq ▸ hbf₀)
        rw [apply_forgetZero c hpP] at h1
        unfold bitForced at h1 ⊢
        rwa [apply_dropLast (c.forest.mem_power.mp hpP) hi] at h1
      exact ⟨check (extraZero c (n + k)).one (ZFSet.pair j b), p,
        (mem_sacksCoordName c (n + k)).mpr ⟨j, hj, b, hb, p, hpP, hbf, rfl⟩,
        hpG, val_check hG.one_mem _⟩
  ext z
  constructor
  · intro hz
    obtain ⟨hzm, i, hi, y, rfl⟩ := mem_restrict.mp hz
    have hyeq := (apply_eq_of_mem (isFunction_of_isFunc
      ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega (n + k))).mp
        (sacksTupleName_mem_tuples c hG))) hzm).symm
    have hi_nk : i ∈ zfNat (n + k) := by
      obtain ⟨j, rfl⟩ := index_cases hi
      exact index_mem (Fin.castAdd k j)
    rw [hyeq, apply_val_sacksTupleName c hG hi_nk, hcoord i hi]
    exact (mem_val_sacksTupleName c hG₀).mpr ⟨i, hi, rfl⟩
  · intro hz
    obtain ⟨i, hi, rfl⟩ := (mem_val_sacksTupleName c hG₀).mp hz
    have hi_nk : i ∈ zfNat (n + k) := by
      obtain ⟨j, rfl⟩ := index_cases hi
      exact index_mem (Fin.castAdd k j)
    refine pair_mem_restrict.mpr ⟨?_, hi⟩
    rw [← hcoord i hi]
    exact (mem_val_sacksTupleName c hG).mpr ⟨i, hi_nk, rfl⟩

end TopologyByExample.Forcing.CaptureTheta
