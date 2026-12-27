/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredModel.Family
import TopologyByExample.Forcing.CreatureQSet.Numbers
import TopologyByExample.Forcing.CreatureQSet.Primitive
import TopologyByExample.Forcing.ProperModels.TraceReflect
import TopologyByExample.Forcing.Arithmetic.Submodel

/-!
# Points of a family after a Laver real

Let `X` be a nested family of functions in a model `M`, and let `L` be a Laver real over `M`. Each
narrow slalom of the extension, for the lengths `(L m + 1) ^ 2`, is avoided by the points of all
but countably many members of `X`. So a countable elementary submodel which contains `X` and `L` is
covered by the point of each member of `X` outside the submodel.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MeasuredModel

open TransitiveModel PartitionForcing PartitionTight PPointLimit RandomGuess PointKept Encodable
open Filter CreatureQSet MeasuredQSet
open ProperIteration (prod_mem_submodel)

/-- The number `v` is the value at `k` of the function described by the string `s`. -/
private def Dec (k : ℕ) (s : Str) (v : ℕ) : Prop :=
  s[Nat.pair k v]? = some true ∧ ∀ w < v, s[Nat.pair k w]? ≠ some true

private theorem Dec.unique {k v w : ℕ} {s : Str} (h : Dec k s v) (h' : Dec k s w) : v = w := by
  rcases Nat.lt_trichotomy v w with hv | hv | hv
  · exact (h'.2 v hv h.1).elim
  · exact hv
  · exact (h.2 w hv h'.1).elim

/-- The values described by the strings of a test. -/
private def Val (L a : ℕ → ℕ) (m v : ℕ) : Prop :=
  v ≤ L m ∧ ∃ t : List Str, encode t = a m ∧ ∃ s : Str, s ∈ t ∧ Dec (L m) s v

private theorem encard_val {L a : ℕ → ℕ} {l : ℕ → ℕ} {e m : ℕ} (h : IsTest l e m (a m)) :
    {v | Val L a m v}.encard ≤ (2 ^ Num.k m : ℕ) := by
  classical
  obtain ⟨t, ht, -, -, hw⟩ := h
  have h1 : t.length ≤ 2 ^ Num.k m :=
    (le_maxWidth hw).trans (Nat.pow_le_pow_right two_pos (Nat.findGreatest_le _))
  have h2 : {v | Val L a m v} ⊆
      (fun s : Str ↦ sInf {v | Dec (L m) s v}) '' (t.toFinset : Set Str) := by
    rintro v ⟨-, t', ht', s, hs, hv⟩
    obtain rfl := encode_injective (ht'.trans ht.symm)
    exact ⟨s, by simpa using hs, (Nat.sInf_mem (s := {v | Dec (L m) s v}) ⟨v, hv⟩).unique hv⟩
  refine (Set.encard_le_encard h2).trans ((Set.encard_image_le _ _).trans ?_)
  rw [Set.encard_coe_eq_coe_finsetCard]
  exact_mod_cast (List.toFinset_card_le _).trans h1

private theorem primrec_two_pow_k : Nat.Primrec fun m ↦ 2 ^ Num.k m :=
  Primrec.nat_iff.mp ((Primrec₂.unpaired'.mp Nat.Primrec.pow).comp (.const 2) Num.primrec_k')

variable {M : CTM.{u}} {G : Set ZFSet.{u}} {X z θ N : ZFSet.{u}} {L : ℕ → ℕ}

/-- **Points of a family after a Laver real.** -/
theorem covers_of_laver (hG : IsGeneric (laverPoset M.carrier) G) (hXM : X ∈ M.carrier)
    (hX : IsNested M.carrier X)
    (hm : ArithModel (M.extend (laverPoset M.carrier) hG).carrier θ N) (hXN : X ∈ N)
    (hrN : val G (laverRealName M.carrier) ∈ N)
    (hr : ∀ i j : ℕ, ZFSet.pair (zfNat i) (zfNat j) ∈ val G (laverRealName M.carrier) ↔ L i = j)
    (hz : z ∈ X) (hzN : z ∉ N) : Covers (reals N) (len L) (pointOf z) := by
  classical
  intro e a ha hT
  have : TransitiveModel (M.extend (laverPoset M.carrier) hG).carrier := (M.extend _ hG).model
  have h𝒩 := hm.arithClosed
  have hne := hm.nonempty
  have hω := hm.omega
  have hωX := prod_mem_submodel hm.model hω hXN
  have hMW : M.carrier ⊆ (M.extend (laverPoset M.carrier) hG).carrier :=
    subset_genericExtension _ hG.one_mem
  have hrω := laverReal_mem_omegaFunsIn M hG
  have hrv := apply_value hrω hr
  have hrf := isFunction_of_isFunc (mem_omegaFunsIn.mp hrω).2
  have hLA := ar_value hm hrN hr
  -- the values of the slalom
  have hV : Ar (reals N) fun p : ℕ × ℕ ↦ Val L a p.1 p.2 := by
    obtain ⟨F, hF, hFL⟩ : ∃ F : ℕ × ℕ → Prop, Ar (reals N) F ∧ ∀ m v, L m = v ↔ F (m, v) :=
      ⟨_, hLA, fun _ _ ↦ Iff.rfl⟩
    obtain ⟨F', hF', hFa⟩ : ∃ F : ℕ × ℕ → Prop, Ar (reals N) F ∧ ∀ m v, a m = v ↔ F (m, v) :=
      ⟨_, ha, fun _ _ ↦ Iff.rfl⟩
    have hpr : Primrec₂ Nat.pair := Primrec₂.natPair
    have : Ar (reals N) fun p : ℕ × ℕ ↦ ∃ k c : ℕ, F (p.1, k) ∧ F' (p.1, c) ∧ p.2 ≤ k ∧
        ∃ t : List Str, encode t = c ∧ ∃ s : Str, s ∈ t ∧ s[Nat.pair k p.2]? = some true ∧
          ∀ w : ℕ, w < p.2 → s[Nat.pair k w]? ≠ some true := by arith h𝒩 [hF, hF', hpr]
    refine this.of_iff fun p ↦ ?_
    simp only [← hFL, ← hFa]
    exact ⟨fun ⟨_, _, h1, h2, h3⟩ ↦ by subst h1 h2; exact h3, fun h ↦ ⟨_, _, rfl, rfl, h⟩⟩
  obtain ⟨F, hF, hFV⟩ := exists_bdef hm (hV.comp h𝒩
    (f := fun p : ℕ × ℕ × ℕ × ℕ × ℕ ↦ (p.1, p.2.1)) (by arith h𝒩))
  obtain ⟨E, hEN, hE⟩ : ∃ E ∈ N, ∀ m v : ℕ, ZFSet.pair (zfNat m) (zfNat v) ∈ E ↔ Val L a m v := by
    refine ⟨_, sep_mem_model hm.model (prod_mem_submodel hm.model hω hω)
      (R := fun q ↦ ∃ m ∈ ZFSet.omega.{u}, ∃ v ∈ ZFSet.omega.{u}, q = ZFSet.pair m v ∧
        ∃ b ∈ ZFSet.omega.{u}, ∃ c ∈ ZFSet.omega.{u}, ∃ d ∈ ZFSet.omega.{u}, F m v b c d) (by
          have hF' : BDef N fun ρ ↦ F (ρ 4) (ρ 3) (ρ 2) (ρ 1) (ρ 0) := bdef_reindex hF
            fun | 0 => 4 | 1 => 3 | 2 => 2 | 3 => 1 | _ => 0
          bdef hne [hF']), fun m v ↦ ?_⟩
    constructor
    · intro h
      obtain ⟨-, m', hm', v', hv', h1, b, hb, c, hc, d, hd, h2⟩ := ZFSet.mem_sep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
      obtain ⟨b, rfl⟩ := mem_omega_iff.mp hb
      obtain ⟨c, rfl⟩ := mem_omega_iff.mp hc
      obtain ⟨d, rfl⟩ := mem_omega_iff.mp hd
      exact (hFV _ _ _ _ _).mp h2
    · exact fun h ↦ ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _,
        zfNat_mem_omega _⟩, _, zfNat_mem_omega _, _, zfNat_mem_omega _, rfl, _, zfNat_mem_omega 0,
        _, zfNat_mem_omega 0, _, zfNat_mem_omega 0, (hFV _ _ _ _ _).mpr h⟩
  -- the slalom in the extension
  have hEW := hm.model.trans hEN
  have hωW : ZFSet.omega.{u} ∈ (M.extend (laverPoset M.carrier) hG).carrier := omega_mem
  have hPW := powersetIn_mem hωW
  let row (m : ZFSet.{u}) := ZFSet.sep (fun v ↦ ZFSet.pair m v ∈ E) ZFSet.omega
  have hrow {m : ZFSet.{u}} (hm' : m ∈ ZFSet.omega) :
      row m ∈ (M.extend (laverPoset M.carrier) hG).carrier := by
    have := trans hωW hm'
    exact sep_mem_of_definable (by zfdef) hωW
  let A := ZFSet.pairSep (fun n y ↦ ∀ v ∈ ZFSet.omega, v ∈ y ↔ ZFSet.pair n v ∈ E) ZFSet.omega
    (powersetIn (M.extend (laverPoset M.carrier) hG).carrier ZFSet.omega)
  have hAW : A ∈ (M.extend (laverPoset M.carrier) hG).carrier := pairSep_mem (by zfdef) hωW hPW
  have hAi {n y : ZFSet.{u}} : ZFSet.pair n y ∈ A ↔ n ∈ ZFSet.omega ∧ y = row n := by
    constructor
    · intro h
      obtain ⟨_, hn, _, hy, he, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      have hy := ((mem_powersetIn hωW).mp hy).2
      exact ⟨hn, ZFSet.ext fun v ↦ ⟨fun hv ↦ ZFSet.mem_sep.mpr ⟨hy hv, (h v (hy hv)).mp hv⟩,
        fun hv ↦ (h v (ZFSet.mem_sep.mp hv).1).mpr (ZFSet.mem_sep.mp hv).2⟩⟩
    · rintro ⟨hn, rfl⟩
      exact ZFSet.mem_pairSep.mpr ⟨n, hn, _, (mem_powersetIn hωW).mpr ⟨hrow hn, ZFSet.sep_subset⟩,
        rfl, fun v hv ↦ ZFSet.mem_sep.trans (and_iff_right hv)⟩
  have hAf : ZFSet.IsFunc ZFSet.omega
      (powersetIn (M.extend (laverPoset M.carrier) hG).carrier ZFSet.omega) A := by
    refine ⟨fun q hq ↦ ?_, fun n hn ↦ ⟨_, hAi.mpr ⟨hn, rfl⟩, fun y hy ↦ (hAi.mp hy).2⟩⟩
    obtain ⟨n, hn, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hq
    exact ZFSet.pair_mem_prod.mpr ⟨hn, hy⟩
  have hAv {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega) : apply A n = row n :=
    apply_eq_of_mem (isFunction_of_isFunc hAf) (hAi.mpr ⟨hn, rfl⟩)
  clear_value A
  obtain ⟨w, hw⟩ := exists_width_of_primrec (V := M.carrier) primrec_two_pow_k
  have hwf := hw.func
  -- the exceptions
  obtain ⟨C, hCM, hCX, ⟨i, hiM, hif, hii⟩, hC⟩ := AgreementSlalom.avoid M hG hXM hX.sub hX.bound
    (fun x hx y hy hxy ↦ by
      have h : ∃ k ∈ ZFSet.omega, apply x k ≠ apply y k := by
        by_contra! hall
        obtain ⟨f, hf⟩ := exists_value (hX.sub hx)
        obtain ⟨g, hg⟩ := exists_value (hX.sub hy)
        have hfg : f = g := funext fun n ↦ zfNat_injective (by
          rw [← apply_value (hX.sub hx) hf, ← apply_value (hX.sub hy) hg]
          exact hall _ (zfNat_mem_omega n))
        subst hfg
        refine hxy (ZFSet.ext fun q ↦ ?_)
        have key {x y : ZFSet.{u}} (hx : x ∈ X)
            (hf : ∀ i j : ℕ, ZFSet.pair (zfNat i) (zfNat j) ∈ x ↔ f i = j)
            (hg : ∀ i j : ℕ, ZFSet.pair (zfNat i) (zfNat j) ∈ y ↔ f i = j) (hq : q ∈ x) :
            q ∈ y := by
          obtain ⟨n, hn, v, hv, rfl⟩ := ZFSet.mem_prod.mp ((mem_omegaFunsIn.mp (hX.sub hx)).2.1 hq)
          obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
          obtain ⟨v, rfl⟩ := mem_omega_iff.mp hv
          exact (hg n v).mpr ((hf n v).mp hq)
        exact ⟨key hx hf hg, key hy hg hf⟩
      obtain ⟨k, hk, hne⟩ := h
      exact ⟨k, hk, fun t ht u hu htx huy j hj hkj heq ↦
        hne (htx.symm.trans ((hX.nested t ht u hu k hk j hj hkj heq).trans huy))⟩)
    hAW (isFunction_of_isFunc hAf) (dom_eq_of_isFunc hAf) (w := w)
    (mem_omegaFunsIn.mpr ⟨hw.mem, hwf⟩) (fun n hn ↦ by
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      have hwn : apply w (zfNat n) = zfNat (2 ^ Num.k n) :=
        apply_eq_of_mem (isFunction_of_isFunc hwf) (hw.val n)
      dsimp only
      rw [hAv hn, hrv, hwn]
      refine ⟨fun v hv ↦ ?_, ?_⟩
      · obtain ⟨hv, hv'⟩ := ZFSet.mem_sep.mp hv
        obtain ⟨v, rfl⟩ := mem_omega_iff.mp hv
        exact (zfNat_mem_iff (n := L n + 1)).mpr (Nat.lt_succ_of_le ((hE _ _).mp hv').1)
      · rw [hasInjectionIn_iff_size (hrow hn) (trans hωW (zfNat_mem_omega _))
          (size_zfNat _ ▸ ENat.natCast_ne_top _), size_zfNat]
        have hsub : {v | v ∈ row (zfNat n)} ⊆ zfNat '' {v | Val L a n v} := fun v hv ↦ by
          obtain ⟨hv, hv'⟩ := ZFSet.mem_sep.mp hv
          obtain ⟨v, rfl⟩ := mem_omega_iff.mp hv
          exact ⟨v, (hE _ _).mp hv', rfl⟩
        exact (Set.encard_le_encard hsub).trans ((Set.encard_image_le _ _).trans
          (encard_val (hT n))))
  -- the exceptions are enumerated in the submodel
  let R (c : ZFSet.{u}) : Prop := (∀ n ∈ ZFSet.omega, ∀ x ∈ X, ∀ y ∈ X, ZFSet.pair n x ∈ c →
      ZFSet.pair n y ∈ c → x = y) ∧
    ∀ x ∈ X, (∀ n ∈ ZFSet.omega, ZFSet.pair n x ∉ c) → ∃ k ∈ ZFSet.omega, ∀ m ∈ ZFSet.omega,
      m ∉ k → ∀ j ∈ ZFSet.omega, ZFSet.pair m j ∈ val G (laverRealName M.carrier) →
        ∀ v ∈ ZFSet.omega, ZFSet.pair j v ∈ x → ZFSet.pair m v ∉ E
  let c₀ := ZFSet.pairSep (fun n x ↦ ZFSet.pair x n ∈ i) ZFSet.omega X
  have hiW := hMW hiM
  have hXW := hMW hXM
  have hc₀ : c₀ ∈ (M.extend (laverPoset M.carrier) hG).carrier := pairSep_mem (by zfdef) hωW hXW
  have hci {n x : ZFSet.{u}} : ZFSet.pair n x ∈ c₀ ↔ n ∈ ZFSet.omega ∧ x ∈ X ∧
      ZFSet.pair x n ∈ i := pair_mem_pairSep
  have hRc : R c₀ := by
    refine ⟨fun n hn x _ y _ hx hy ↦ ?_, fun x hx h ↦ ?_⟩
    · have h1 := (hci.mp hx).2.2
      have h2 := (hci.mp hy).2.2
      exact hii x (ZFSet.pair_mem_prod.mp (hif.1 h1)).1 y (ZFSet.pair_mem_prod.mp (hif.1 h2)).1 n hn
        h1 h2
    · have hxC : x ∉ C := fun hxC ↦ by
        obtain ⟨n, hn, -⟩ := hif.2 x hxC
        have hnω := (ZFSet.pair_mem_prod.mp (hif.1 hn)).2
        exact h n hnω (hci.mpr ⟨hnω, hx, hn⟩)
      obtain ⟨k, hk, h'⟩ := hC x hx hxC
      refine ⟨k, hk, fun m hm' hmk j _ hj v _ hv hvE ↦ ?_⟩
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm'
      refine h' _ hm' (zfNat_subset_iff.mpr (not_lt.mp fun h ↦ hmk (zfNat_mem_iff.mpr h))) ?_
      rw [apply_eq_of_mem hrf hj, hAv hm',
        apply_eq_of_mem (isFunction_of_isFunc (mem_omegaFunsIn.mp (hX.sub hx)).2) hv]
      exact ZFSet.mem_sep.mpr ⟨‹_›, hvE⟩
  obtain ⟨c, hcN, hc1, hc2⟩ := exists_mem_model hm.model hωX (R := R) (by unfold R; bdef hne) hc₀
    (fun q hq ↦ by
      obtain ⟨n, hn, x, hx, rfl, -⟩ := ZFSet.mem_pairSep.mp hq
      exact ZFSet.pair_mem_prod.mpr ⟨hn, hx⟩) hRc
  obtain ⟨k, hk, h⟩ := hc2 z hz fun n hn hnz ↦ hzN (by
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨y, hyN, hy⟩ := hm.model.pick (hm.model.section_mem hXN hcN (hm.nat n))
      ⟨z, ZFSet.mem_sep.mpr ⟨hz, hnz⟩⟩
    obtain ⟨hyX, hy⟩ := ZFSet.mem_sep.mp hy
    rwa [hc1 _ hn z hz y hyX hnz hy])
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  obtain ⟨f, hf⟩ := exists_value (hX.sub hz)
  filter_upwards [eventually_ge_atTop k] with m hmk hh
  refine h _ (zfNat_mem_omega m) (fun h ↦ absurd (zfNat_mem_iff.mp h) (not_lt.mpr hmk)) _
    (zfNat_mem_omega (L m)) ((hr _ _).mpr rfl) _ (zfNat_mem_omega (f (L m))) ((hf _ _).mpr rfl)
    ((hE _ _).mpr ?_)
  have hfb : f (L m) ≤ L m := by
    have := hX.bound z hz _ (zfNat_mem_omega (L m))
    rwa [apply_value (hX.sub hz) hf, zfNat_subset_iff] at this
  obtain ⟨t, ht, -, hlen, -⟩ := id (hT m)
  have hs := (hits_iff (x := pointOf z) hlen).mp (ht ▸ hh)
  refine ⟨hfb, t, ht, _, hs, ?_⟩
  have hget {v : ℕ} (hv : v ≤ L m) : (seg (pointOf z) (len L m))[Nat.pair (L m) v]? = some true ↔
      f (L m) = v := by
    rw [seg, List.getElem?_map, List.getElem?_range (show _ < len L m from pair_lt le_rfl hv), ← hf]
    simp [pointOf]
  exact ⟨(hget hfb).mpr rfl, fun v hv h ↦ by
    have := (hget (hv.le.trans hfb)).mp h
    omega⟩

end TopologyByExample.Forcing.MeasuredModel
