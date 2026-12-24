/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.IndExtFanTower
public import TopologyByExample.Forcing.Tools.ElemGeneric
public import TopologyByExample.Forcing.FormulaMeta.ElemTactic
public import TopologyByExample.Forcing.CaptureTheta.FanUltraProps
public import TopologyByExample.Forcing.CaptureTheta.FanLimits

/-!
# Unconditional `ReadMatches` and elementary trace agreement

Proves that any `N`-generic filter `G_x` on `(S.iters n).poset` matching
`On (zfNat n) x` on base conditions and extending `G₀ ∩ N` automatically
agrees with `TowerRO.read_cond` / `TowerRO.read_tab` on all codes in
`N[G₀ ∩ N]` — with **no** extra `ReadMatches` or `hTrace` field needed on
`IndExtState`:

1. `isNGenericIn_one_of_ccc`: for any ccc poset `P` with `P.P, P.le ∈ N`,
   `P.one` is `(N, P)`-generic.
2. `leafPos` / `leafNeg`: `Δ₀`-definable base-condition sets in `N` deciding
   cylinder bits `apply (apply x i) j = k` (resp. `≠ k`) on `extraZeroLift s c n`.
3. `readMatches_any_code`: well-founded induction on `IsCodeEval` using a
   bounded decision pair `(Hpos, Hneg) ∈ N` (via `elem_witness`), proving
   `q ∈ G_x ↔ evalCodeOn W₀ n C x` for every `q ∈ (S.iters n).poset.P ∩ N`
   and every Borel code `C ∈ genericSubmodel (S.iters 0).poset N G₀` reading
   `roCone (S.iters n).poset q`.
4. `avoids_nonpos_of_elem_ccc`: any `Distinct` tuple `x ∈ tuples s.middle c.X (zfNat n)`
   avoiding `N` avoids every non-positive set in `s.middle[G₀]` whose
   `P₀`-name lies in `N` (by `ccc_covers_countable_subset` + `elem_witness`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureWide CaptureIteration CaptureIteration.Plan CaptureTheta CaptureFan
open CaptureBorelStep TagPartition Tools

variable {s : WideSource.{u}} {c : Construction s.ground.carrier}
  {P_tag : TagPartition s.middle} {δ θ : ZFSet.{u}}

/-! ### 1. `IsNGenericIn` for ccc posets -/

/-- Under `HasCCC M.carrier P`, `P.one` is `(N, P)`-generic whenever
`P.P, P.le ∈ N` and `N ≺ H(θ)^M` with `aleph1In M.carrier ∈ θ`. -/
theorem isNGenericIn_one_of_ccc {M : CTM.{u}} {P : ForcingPoset M.carrier}
    (hccc : HasCCC M.carrier P) {θ N : ZFSet.{u}}
    (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (h1θ : aleph1In M.carrier ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn M.carrier θ) N)
    (hPN : P.P ∈ N) (hLN : P.le ∈ N) :
    IsNGenericIn M.carrier P N P.one := by
  refine ⟨P.one_mem_P, fun D hDN hDSub hDense ↦ ?_⟩
  obtain ⟨A, hAN, hAD, hAsubN, _, hAMax⟩ :=
    exists_elem_max_antichain_countable hccc hθM hθReg h1θ hEl hPN hLN hDN hDSub hDense
  intro q hqP
  obtain ⟨a, haA, w, hwP, hwq, hwa⟩ := hAMax.2 q hqP.mem_left
  exact ⟨a, ZFSet.mem_inter.mpr ⟨hAD haA, hAsubN haA⟩, w, hwP, hwq, hwa⟩

/-! ### 2. Sacks tree depth and base cylinder-bit decision sets -/

/-- Every Sacks tree contains a node whose domain contains any given `j ∈ ω`. -/
theorem sacks_exists_mem_dom {M : Set ZFSet.{u}} {T : ZFSet.{u}}
    (hT : IsSacksTree M T) {j : ZFSet.{u}} (hj : j ∈ ZFSet.omega.{u}) :
    ∃ t ∈ T, j ∈ dom t := by
  have hlen : ∀ t ∈ T, ∃ d : ℕ, dom t = zfNat.{u} d := fun t ht ↦ by
    obtain ⟨n, hn, hf⟩ := mem_finSeqs.mp (hT.subset_finSeqs ht)
    obtain ⟨d, rfl⟩ := mem_omega_iff.mp hn
    exact ⟨d, dom_eq_of_isFunc hf⟩
  have haux : ∀ m : ℕ, ∃ t ∈ T, zfNat.{u} m ∈ dom t := by
    intro m; induction m with
    | zero =>
      obtain ⟨u, hu, -, hs⟩ := hT.exists_split hT.2.2.1
      obtain ⟨d, hd⟩ := hlen u hu
      refine ⟨snoc u (zfNat 0), hs.1, mem_dom.mpr ?_⟩
      cases d with
      | zero => exact ⟨zfNat 0, mem_snoc.mpr (.inl (by rw [hd]))⟩
      | succ d' =>
        have h0u : zfNat.{u} 0 ∈ dom u := hd.symm ▸ mem_zfNat_nat_iff.mpr ⟨0, Nat.succ_pos _, rfl⟩
        obtain ⟨w, hw⟩ := mem_dom.mp h0u
        exact ⟨w, mem_snoc.mpr (.inr hw)⟩
    | succ m ih =>
      obtain ⟨t, ht, hmt⟩ := ih
      obtain ⟨u, hu, htu, hs⟩ := hT.exists_split ht
      obtain ⟨d, hd⟩ := hlen u hu
      have hmd : m < d := by
        obtain ⟨w, hw⟩ := mem_dom.mp hmt
        have hm' : zfNat.{u} m ∈ zfNat.{u} d := hd ▸ mem_dom.mpr ⟨w, htu hw⟩
        obtain ⟨k, hk, he⟩ := mem_zfNat_nat_iff.mp hm'
        rwa [zfNat_injective he]
      refine ⟨snoc u (zfNat 0), hs.1, mem_dom.mpr ?_⟩
      rcases Nat.lt_or_eq_of_le (Nat.succ_le_of_lt hmd) with hlt | rfl
      · obtain ⟨w, hw⟩ := mem_dom.mp (hd.symm ▸ mem_zfNat_nat_iff.mpr ⟨m + 1, hlt, rfl⟩)
        exact ⟨w, mem_snoc.mpr (.inr hw)⟩
      · exact ⟨zfNat 0, mem_snoc.mpr (.inl (by rw [hd]))⟩
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hj
  exact haux m

/-- Base conditions in `extraZeroLift s c n` forcing `apply (apply x i) j = k`. -/
def leafPos (s : WideSource.{u}) (c : Construction s.ground.carrier)
    (n : ℕ) (i j k : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun a ↦ (∃ t ∈ apply a i, j ∈ dom t ∧ apply t j = k) ∧
      ∀ t ∈ apply a i, j ∈ dom t → apply t j = k)
    (extraZeroLift s c n).P

/-- Base conditions in `extraZeroLift s c n` forcing `apply (apply x i) j ≠ k`. -/
def leafNeg (s : WideSource.{u}) (c : Construction s.ground.carrier)
    (n : ℕ) (i j k : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun a ↦ (∃ t ∈ apply a i, j ∈ dom t ∧ apply t j ≠ k) ∧
      ∀ t ∈ apply a i, j ∈ dom t → apply t j ≠ k)
    (extraZeroLift s c n).P

/-- `leafPos` and `leafNeg` are mutually incompatible in `extraZeroLift s c n`. -/
theorem leafPos_incompat_leafNeg {n : ℕ} {i j k a b : ZFSet.{u}}
    (hi : i ∈ zfNat.{u} n) (hj : j ∈ ZFSet.omega.{u})
    (ha : a ∈ leafPos s c n i j k) (hb : b ∈ leafNeg s c n i j k) :
    ¬ (extraZeroLift s c n).Compat a b := by
  rintro ⟨w, hw, hwa, hwb⟩
  have hwa_sub := (c.forest.le_iff.mp hwa).2.2 i hi
  have hwb_sub := (c.forest.le_iff.mp hwb).2.2 i hi
  have hwi : IsSacksTree s.middle.carrier (apply w i) :=
    let ht := c.forest.tree (apply_mem_codomain (c.forest.mem_power.mp hw) hi)
    ⟨s.ground_sub ht.1, ht.2⟩
  obtain ⟨t', ht'w, hjt'⟩ := sacks_exists_mem_dom hwi hj
  exact (ZFSet.mem_sep.mp hb).2.2 t' (hwb_sub ht'w) hjt'
    ((ZFSet.mem_sep.mp ha).2.2 t' (hwa_sub ht'w) hjt')

/-- `leafPos ∪ leafNeg` is dense in `extraZeroLift s c n`. -/
theorem leaf_dense {n : ℕ} {i j k : ZFSet.{u}}
    (hi : i ∈ zfNat.{u} n) (hj : j ∈ ZFSet.omega.{u}) :
    (extraZeroLift s c n).IsDense (leafPos s c n i j k ∪ leafNeg s c n i j k) := by
  intro a ha
  have haf := c.forest.mem_power.mp ha
  have hai_J : apply a i ∈ c.J := apply_mem_codomain haf hi
  have hai_S : IsSacksTree s.ground.carrier (apply a i) := c.forest.tree hai_J
  obtain ⟨t₀, ht₀, hjt₀⟩ := sacks_exists_mem_dom hai_S hj
  have ht₀_f := hai_S.subset_finSeqs ht₀
  let T' := sacksSubtree (apply a i) t₀
  have hT'_J : T' ∈ c.J := c.forest.cone _ hai_J t₀ ht₀
  let a' := insert (ZFSet.pair i T') (ZFSet.sep (fun z ↦ z ≠ ZFSet.pair i (apply a i)) a)
  have ha'_f : ZFSet.IsFunc (zfNat.{u} n) c.J a' := by
    refine ⟨fun z hz ↦ ?_, fun l hl ↦ ?_⟩
    · rcases ZFSet.mem_insert_iff.mp hz with rfl | hza
      · exact ZFSet.pair_mem_prod.mpr ⟨hi, hT'_J⟩
      · exact haf.1 (ZFSet.sep_subset hza)
    · by_cases hli : l = i
      · subst hli
        refine ⟨T', ZFSet.mem_insert _ _, fun w hw ↦ ?_⟩
        rcases ZFSet.mem_insert_iff.mp hw with heq | hza
        · exact (ZFSet.pair_inj.mp heq).2
        · have ⟨hza_a, hne⟩ := ZFSet.mem_sep.mp hza
          have hweq := apply_eq_of_mem (isFunction_of_isFunc haf) hza_a
          exact (hne (hweq ▸ rfl)).elim
      · obtain ⟨w, hw, hwu⟩ := haf.2 l hl
        have hne : ZFSet.pair l w ≠ ZFSet.pair i (apply a i) :=
          fun h ↦ hli (ZFSet.pair_inj.mp h).1
        refine ⟨w, ZFSet.mem_insert_of_mem _ (ZFSet.mem_sep.mpr ⟨hw, hne⟩), fun w' hw' ↦ ?_⟩
        rcases ZFSet.mem_insert_iff.mp hw' with heq | hza
        · exact (hli (ZFSet.pair_inj.mp heq).1).elim
        · exact hwu w' (ZFSet.sep_subset hza)
  have ha'_P : a' ∈ (extraZeroLift s c n).P := c.forest.mem_power.mpr ha'_f
  have ha'_app : apply a' i = T' :=
    apply_eq_of_mem (isFunction_of_isFunc ha'_f) (ZFSet.mem_insert _ _)
  have ha'_le : (extraZeroLift s c n).Le a' a := by
    refine c.forest.le_iff.mpr ⟨ha'_f, haf, fun l hl ↦ ?_⟩
    by_cases hli : l = i
    · subst hli; rw [ha'_app]; exact laverSubtree_subset _ _
    · obtain ⟨w, hw, _⟩ := haf.2 l hl
      have hne : ZFSet.pair l w ≠ ZFSet.pair i (apply a i) :=
        fun h ↦ hli (ZFSet.pair_inj.mp h).1
      rw [apply_eq_of_mem (isFunction_of_isFunc ha'_f)
          (ZFSet.mem_insert_of_mem _ (ZFSet.mem_sep.mpr ⟨hw, hne⟩)),
        apply_eq_of_mem (isFunction_of_isFunc haf) hw]
  have ht₀_T' : t₀ ∈ T' :=
    ZFSet.mem_sep.mpr ⟨ht₀, .inl fun _ h ↦ h⟩
  have hagree : ∀ t ∈ T', j ∈ dom t → apply t j = apply t₀ j := fun t ht hjt ↦ by
    obtain ⟨ht_a, hcmp⟩ := ZFSet.mem_sep.mp ht
    rcases hcmp with htt₀ | ht₀t
    · obtain ⟨w, hw⟩ := mem_dom.mp hjt
      exact (apply_eq_of_mem (finSeqs_isFunction (hai_S.subset_finSeqs ht_a)) hw).trans
        (apply_eq_of_mem (finSeqs_isFunction ht₀_f) (htt₀ hw)).symm
    · obtain ⟨w, hw⟩ := mem_dom.mp hjt₀
      exact (apply_eq_of_mem (finSeqs_isFunction (hai_S.subset_finSeqs ht_a)) (ht₀t hw)).trans
        (apply_eq_of_mem (finSeqs_isFunction ht₀_f) hw).symm
  by_cases heq : apply t₀ j = k
  · exact ⟨a', ZFSet.mem_union.mpr (.inl (ZFSet.mem_sep.mpr ⟨ha'_P,
      ⟨t₀, ha'_app ▸ ht₀_T', hjt₀, heq⟩,
      fun t ht hjt ↦ (hagree t (ha'_app ▸ ht) hjt).trans heq⟩)), ha'_le⟩
  · exact ⟨a', ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr ⟨ha'_P,
      ⟨t₀, ha'_app ▸ ht₀_T', hjt₀, heq⟩,
      fun t ht hjt ↦ fun h ↦ heq ((hagree t (ha'_app ▸ ht) hjt).symm.trans h)⟩)), ha'_le⟩

/-- Soundness of `leafPos` and `leafNeg` for `On (zfNat n) x a`. -/
theorem leaf_sound_on {n : ℕ} {i j k x a : ZFSet.{u}}
    (hi : i ∈ zfNat.{u} n) (hj : j ∈ ZFSet.omega.{u})
    (hx : x ∈ tuples s.middle.carrier (cantorRealsIn s.middle.carrier) (zfNat n))
    (hon : On (zfNat n) x a) :
    (a ∈ leafPos s c n i j k → apply (apply x i) j = k) ∧
    (a ∈ leafNeg s c n i j k → apply (apply x i) j ≠ k) := by
  have hxi : apply x i ∈ cantorRealsIn s.middle.carrier :=
    apply_mem_codomain ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega n)).mp hx) hi
  obtain ⟨_, hxd⟩ := mem_cantorRealsIn.mp hxi
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hj
  let t := restrict (apply x i) (zfNat (m + 1))
  have ht_sub : t ⊆ apply x i := fun _ hz ↦ (mem_restrict.mp hz).1
  have ht_mem : t ∈ rndBinSeqs.{u} := by
    refine mem_finSeqs.mpr ⟨zfNat (m + 1), zfNat_mem_omega (m + 1),
      ⟨fun z hz ↦ ?_, fun l hl ↦ ?_⟩⟩
    · obtain ⟨hzx, l, hl, w, rfl⟩ := mem_restrict.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hl, (ZFSet.pair_mem_prod.mp (hxd.1 hzx)).2⟩
    · have hlω : l ∈ ZFSet.omega.{u} :=
        let ⟨k, _, he⟩ := mem_zfNat_nat_iff.mp hl; he ▸ zfNat_mem_omega k
      obtain ⟨w, hw, hwu⟩ := hxd.2 l hlω
      exact ⟨w, mem_restrict.mpr ⟨hw, l, hl, w, rfl⟩,
        fun w' hw' ↦ hwu w' (mem_restrict.mp hw').1⟩
  have ht_a : t ∈ apply a i := hon i hi t ht_mem ht_sub
  obtain ⟨w, hw, _⟩ := hxd.2 (zfNat m) (zfNat_mem_omega m)
  have hwt : ZFSet.pair (zfNat m) w ∈ t :=
    mem_restrict.mpr ⟨hw, zfNat m, mem_zfNat_nat_iff.mpr ⟨m, Nat.lt_succ_self m, rfl⟩, w, rfl⟩
  have hj_dom : zfNat m ∈ dom t := mem_dom.mpr ⟨w, hwt⟩
  have hval_eq : apply t (zfNat m) = apply (apply x i) (zfNat m) :=
    (apply_eq_of_mem (isFunction_restrict (isFunction_of_isFunc hxd)) hwt).trans
      (apply_eq_of_mem (isFunction_of_isFunc hxd) hw).symm
  exact ⟨fun ha ↦ hval_eq ▸ (ZFSet.mem_sep.mp ha).2.2 t ht_a hj_dom,
    fun ha ↦ hval_eq ▸ (ZFSet.mem_sep.mp ha).2.2 t ht_a hj_dom⟩

/-- `leafPos` and `leafNeg` belong to `N` when `i, j, k, (extraZeroLift s c n).P ∈ N`. -/
theorem leaf_mem_N {N θ : ZFSet.{u}}
    (hθM : θ ∈ s.middle.carrier) (hθReg : IsRegularCardinalIn s.middle.carrier θ)
    (hωθ : ZFSet.omega.{u} ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn s.middle.carrier θ) N)
    {n : ℕ} (hBPN : (extraZeroLift s c n).P ∈ N)
    {i j k : ZFSet.{u}} (hiN : i ∈ N) (hjN : j ∈ N) (hkN : k ∈ N) :
    leafPos s c n i j k ∈ N ∧ leafNeg s c n i j k ∈ N := by
  have h1 : leafPos s c n i j k ∈ N := by
    unfold leafPos; elem_sep_mem
  have h2 : leafNeg s c n i j k ∈ N := by
    unfold leafNeg; elem_sep_mem
  exact ⟨h1, h2⟩

/-! ### 3. `avoids_nonpos_of_elem_ccc` -/

/-- `IsCountableIn` is equivalent to a bounded `H(θ)` injection into `ω`
on subsets of any `X ∈ H(θ)^M`. -/
private theorem isCountableIn_iff_htheta {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ X D : ZFSet.{u}} (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (hωθ : ZFSet.omega.{u} ∈ θ) (hXH : X ∈ heredCardLtIn M θ)
    (hDM : D ∈ M) (hDX : D ⊆ X) :
    IsCountableIn M D ↔ ∃ f ∈ heredCardLtIn M θ,
      ZFSet.IsFunc D ZFSet.omega.{u} f ∧
      ∀ a ∈ D, ∀ b ∈ D, ∀ m ∈ ZFSet.omega.{u},
        ZFSet.pair a m ∈ f → ZFSet.pair b m ∈ f → a = b := by
  constructor
  · rintro ⟨f, hfM, hff, hfi⟩
    have hprodH := prod_mem_heredCardLtIn hθM hθReg hωθ
      (subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hDM hXH hDX)
      (omega_mem_heredCardLtIn hθM hθReg.1 hωθ)
    exact ⟨f, subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hfM hprodH hff.1, hff, hfi⟩
  · rintro ⟨f, hfH, hff, hfi⟩
    exact ⟨f, ((mem_heredCardLtIn hθM hθReg.1).mp hfH).1, hff, hfi⟩

/-- `HThetaFormula` for `∃ f ∈ H(θ), IsFunc D ω f ∧ Injective f` via
direct `HThetaFormula` combinators. -/
private theorem htheta_hasInj_rel {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ : ZFSet.{u}} (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (hωθ : ZFSet.omega.{u} ∈ θ) :
    HThetaFormula M θ (fun ρ ↦
      ∃ f ∈ heredCardLtIn M θ, ZFSet.IsFunc (ρ 0) (ρ 1) f ∧
        ∀ a ∈ ρ 0, ∀ b ∈ ρ 0, ∀ m ∈ ρ 1,
          ZFSet.pair a m ∈ f → ZFSet.pair b m ∈ f → a = b) := by
  have _ := hωθ
  exact HThetaFormula.ex (by
    have h1 : HThetaFormula M θ (fun σ ↦ ZFSet.IsFunc (σ 1) (σ 2) (σ 0)) := by
      htheta_auto
    have h2 : HThetaFormula M θ (fun σ ↦
        ∀ a ∈ σ 1, ∀ b ∈ σ 1, ∀ m ∈ σ 2,
          ZFSet.pair a m ∈ σ 0 → ZFSet.pair b m ∈ σ 0 → a = b) := by
      htheta_auto
    exact (h1.and h2).of_iff fun _ _ ↦ Iff.rfl)

set_option linter.longDeclaration false in
/-- Any `Distinct` tuple `x ∈ tuples s.middle c.X (zfNat n)` avoiding `N`
avoids every non-positive set `val G₀ B_name` with `B_name ∈ N`, because `P₀`
is ccc so the countable witness `D ⊆ c.X` is covered by a countable `D' ∈ N`. -/
theorem avoids_nonpos_of_elem_ccc {P₀ : ForcingPoset s.middle.carrier}
    (hccc₀ : HasCCC s.middle.carrier P₀)
    {N θ : ZFSet.{u}}
    (hθM : θ ∈ s.middle.carrier) (hθReg : IsRegularCardinalIn s.middle.carrier θ)
    (h1θ : aleph1In s.middle.carrier ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn s.middle.carrier θ) N)
    (hP₀N : P₀.P ∈ N) (hL₀N : P₀.le ∈ N) (h1₀N : P₀.one ∈ N)
    (hpowX : TransitiveModel.powersetIn s.middle.carrier c.X ∈
      heredCardLtIn s.middle.carrier θ)
    (hXN : c.X ∈ N)
    {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric P₀ G₀)
    {n : ℕ} {B_name x : ZFSet.{u}}
    (hBN : B_name ∈ N) (hBName : IsName P₀.P B_name)
    (hnp : ¬ Positive (s.middle.extend P₀ hG₀).carrier c.X (zfNat n) (val G₀ B_name))
    (hx : x ∈ tuples s.middle.carrier c.X (zfNat n))
    (hxd : Distinct (zfNat n) x)
    (hxN : CaptureVertices.Avoids (zfNat n) x N) :
    x ∉ val G₀ B_name := by
  let W₀ := (s.middle.extend P₀ hG₀).carrier
  have hωθ := omega_mem_of_aleph1_mem hθReg h1θ
  have hH := heredCardLtIn_isTransitive hθM hθReg.1
  have hXM : c.X ∈ s.middle.carrier := s.ground_sub c.mem_X
  have hBM : B_name ∈ s.middle.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hBN)).1
  have hnw : zfNat.{u} n ∈ ZFSet.omega.{u} := zfNat_mem_omega n
  have hnv : zfNat.{u} n ∈ s.middle.carrier := TransitiveModel.trans omega_mem hnw
  have hTm : tuples s.middle.carrier c.X (zfNat n) ∈ s.middle.carrier :=
    tuples_mem _ hXM _ hnv
  have hG₀N := elem_generic_inter hθM hθReg h1θ hEl hccc₀ hP₀N hL₀N h1₀N hG₀
  have hωN : ZFSet.omega.{u} ∈ N := elemSubmodel_omega_mem hθM hθReg hωθ hEl ⟨c.X, hXN⟩
  have hpowXN : TransitiveModel.powersetIn s.middle.carrier c.X ∈ N := by
    let φ : ZFFormula := .all (.iff (.mem 0 1) (.all (.imp (.mem 0 1) (.mem 0 3))))
    have huniq : ∀ y ∈ heredCardLtIn s.middle.carrier θ,
        Realize { z | z ∈ heredCardLtIn s.middle.carrier θ } φ (envCons y (fun _ ↦ c.X)) ↔
          y = TransitiveModel.powersetIn s.middle.carrier c.X := by
      intro y hyH
      simp only [φ, realize_all, realize_iff, realize_mem, realize_imp,
        envCons_zero, envCons_succ]
      constructor
      · intro hall; refine ZFSet.ext fun w ↦ ?_
        by_cases hw : w ∈ heredCardLtIn s.middle.carrier θ
        · simpa [mem_powersetIn hXM, ((mem_heredCardLtIn hθM hθReg.1).mp hw).1,
            ZFSet.subset_def] using (hall w hw).trans (forall_congr' fun z ↦
              ⟨fun h hz ↦ h (hH _ hw hz) hz, fun h _ hz ↦ h hz⟩)
        · exact ⟨fun h ↦ (hw (hH _ hyH h)).elim, fun h ↦ (hw (hH _ hpowX h)).elim⟩
      · rintro rfl w hwH
        simp only [mem_powersetIn hXM, ((mem_heredCardLtIn hθM hθReg.1).mp hwH).1, true_and,
          ZFSet.subset_def]
        exact forall_congr' fun z ↦ ⟨fun h _ hz ↦ h hz, fun h hz ↦ h (hH _ hwH hz) hz⟩
    obtain ⟨P, hPN, hPR⟩ := elemSubmodel_witness hEl (φ := φ) (fun _ ↦ hXN)
      ⟨_, hpowX, (huniq _ hpowX).mpr rfl⟩
    rwa [(huniq P (hEl.1 hPN)).mp hPR] at hPN
  have hTH : tuples s.middle.carrier c.X (zfNat n) ∈ heredCardLtIn s.middle.carrier θ :=
    subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hTm
      (finSeqs_mem_heredCardLtIn hθM hθReg hωθ (hEl.1 hXN))
      fun _ ht ↦ mem_finSeqs.mpr ⟨zfNat n, hnw, (mem_tuples hXM hnw).mp ht⟩
  have hTN : tuples s.middle.carrier c.X (zfNat n) ∈ N := by
    have hznN : zfNat.{u} n ∈ N :=
      elemSubmodel_countable_subset hθM hθReg hωθ hEl hωN isCountableIn_omega hnw
    obtain ⟨fc, hfc⟩ : HThetaFormula s.middle.carrier θ (fun ρ ↦ ZFSet.IsFunc (ρ 2) (ρ 3) (ρ 0)) :=
      by htheta_auto
    let φ : ZFFormula := .all (.iff (.mem 0 1) fc)
    have huniq : ∀ T ∈ heredCardLtIn s.middle.carrier θ,
        Realize { z | z ∈ heredCardLtIn s.middle.carrier θ } φ
          (envCons T (envCons (zfNat n) (fun _ ↦ c.X))) ↔
        T = tuples s.middle.carrier c.X (zfNat n) := by
      intro T hTH'
      simp only [φ, realize_all, realize_iff, realize_mem, envCons_zero, envCons_succ]
      have hiff : ∀ y ∈ heredCardLtIn s.middle.carrier θ,
          Realize { z | z ∈ heredCardLtIn s.middle.carrier θ } fc
            (envCons y (envCons T (envCons (zfNat n) (fun _ ↦ c.X)))) ↔
            ZFSet.IsFunc (zfNat n) c.X y := fun y hy ↦ by
        have := hfc (envCons y (envCons T (envCons (zfNat n) (fun _ ↦ c.X)))) fun i ↦ by
          rcases i with _ | _ | _ | _
          · exact hy
          · exact hTH'
          · exact hH _ (omega_mem_heredCardLtIn hθM hθReg.1 hωθ) hnw
          · exact hEl.1 hXN
        simpa only [envCons_zero, envCons_succ] using this
      constructor
      · intro hall; refine ZFSet.ext fun y ↦ ?_
        by_cases hy : y ∈ heredCardLtIn s.middle.carrier θ
        · exact (hall y hy).trans ((hiff y hy).trans (mem_tuples hXM hnw).symm)
        · exact ⟨fun h ↦ (hy (hH _ hTH' h)).elim, fun h ↦ (hy (hH _ hTH h)).elim⟩
      · rintro rfl y hy
        exact (mem_tuples hXM hnw).trans (hiff y hy).symm
    obtain ⟨T, hTN, hTR⟩ := elemSubmodel_witness hEl (φ := φ)
      (ρ := envCons (zfNat n) (fun _ ↦ c.X))
      (fun i ↦ by rcases i with _ | _ <;> assumption) ⟨_, hTH, (huniq _ hTH).mpr rfl⟩
    rwa [(huniq T (hEl.1 hTN)).mp hTR] at hTN
  -- Extract a countable `D' ∈ s.middle` covering `D` via `ccc_covers_countable_subset`.
  simp only [Positive, not_forall, not_exists, not_and] at hnp
  obtain ⟨D, hDW₀, hDX, hDc, hcov⟩ := hnp
  obtain ⟨D', hD'M, hD'X, hD'c, hDD'⟩ :=
    ccc_covers_countable_subset P₀ hccc₀ hG₀ hXM hDW₀ hDX hDc
  -- Find `p₀ ∈ G₀` forcing that no distinct tuple in `c.X^n` avoiding `D'` enters `B_name`.
  have hleft_hit : ∃ p ∈ G₀, ∃ D'' ∈ TransitiveModel.powersetIn s.middle.carrier c.X,
      IsCountableIn s.middle.carrier D'' ∧
      ∀ t ∈ tuples s.middle.carrier c.X (zfNat n), Distinct (zfNat n) t →
        CaptureVertices.Avoids (zfNat n) t D'' →
        ¬ ∃ q ∈ P₀.P, P₀.Le q p ∧ ForcesMem P₀ q (check P₀.one t) B_name := by
    have hD'P : D' ∈ TransitiveModel.powersetIn s.middle.carrier c.X :=
      (mem_powersetIn hXM).mpr ⟨hD'M, hD'X⟩
    let S_good := ZFSet.sep (fun t ↦ Distinct (zfNat n) t ∧ CaptureVertices.Avoids (zfNat n) t D')
      (tuples s.middle.carrier c.X (zfNat n))
    have hS_m : S_good ∈ s.middle.carrier := by
      dsimp only [S_good]; unfold CaptureVertices.Avoids
      exact sep_mem_of_definable (by zfdef [definable_distinct, def_app, app_mem]) hTm
    have hval_empty : Realize W₀ (.not (.ex (.and (.mem 0 1) (.mem 0 2))))
        (val G₀ ∘ envCons (check P₀.one S_good) (fun _ ↦ B_name)) := by
      simp only [realize_not, realize_ex, realize_and, realize_mem, Function.comp_apply,
        envCons_zero, envCons_succ, val_check hG₀.one_mem S_good]
      rintro ⟨t, _, htS, htB⟩
      obtain ⟨htT, htd, hav⟩ := ZFSet.mem_sep.mp htS
      have htW₀ : t ∈ tuples W₀ c.X (zfNat n) := by
        have htf := (mem_tuples hXM hnw).mp htT
        have : TransitiveModel (genericExtension s.middle.carrier P₀.P G₀) :=
          inferInstanceAs (TransitiveModel (s.middle.extend P₀ hG₀).carrier)
        exact (mem_tuples (subset_genericExtension P₀ hG₀.one_mem hXM) hnw).mpr htf
      exact hcov t htW₀ htd (fun i hi hm ↦ hav i hi (hDD' hm)) htB
    obtain ⟨p₀, hp₀G, hp₀F⟩ := (truth_lemma hG₀ (.not (.ex (.and (.mem 0 1) (.mem 0 2))))
      (fun i ↦ by rcases i with _ | _ <;> [exact check_mem P₀.one_mem hS_m; exact hBM])
      (fun i ↦ by rcases i with _ | _ <;>
        [exact isName_check P₀.one_mem_P S_good; exact hBName])).mp hval_empty
    refine ⟨p₀, hp₀G, D', hD'P, hD'c, fun t htT htd hav ⟨q, hqP, hqp₀, hF⟩ ↦ ?_⟩
    obtain ⟨G₁, hG₁, hqG₁⟩ := exists_generic s.middle P₀ hqP
    have hR := (forces_iff_forall_generic s.middle P₀ (.not (.ex (.and (.mem 0 1) (.mem 0 2))))
      (hG₀.subset hp₀G)
      (fun i ↦ by rcases i with _ | _ <;> [exact check_mem P₀.one_mem hS_m; exact hBM])
      (fun i ↦ by rcases i with _ | _ <;>
        [exact isName_check P₀.one_mem_P S_good; exact hBName])).mp
      hp₀F G₁ hG₁ (hG₁.upward hqG₁ (hG₀.subset hp₀G) hqp₀)
    simp only [realize_not, realize_ex, realize_and, realize_mem, Function.comp_apply,
      envCons_zero, envCons_succ, val_check hG₁.one_mem S_good] at hR
    have htB₁ : t ∈ val G₁ B_name := by
      have htM := TransitiveModel.trans hTm htT
      have h1 := (truth_mem hG₁ (check_mem P₀.one_mem htM) hBM
        (isName_check P₀.one_mem_P t) hBName).mpr ⟨q, hqG₁, hF⟩
      rwa [val_check hG₁.one_mem t] at h1
    exact hR ⟨t, subset_genericExtension P₀ hG₁.one_mem (TransitiveModel.trans hTm htT),
      ZFSet.mem_sep.mpr ⟨htT, htd, hav⟩, htB₁⟩
  have hdef_cnt : Definable1 s.middle.carrier (IsCountableIn s.middle.carrier) :=
    definable1_isCountableIn
  have hdef_fm : Definable3 s.middle.carrier fun q t b ↦ ForcesMem P₀ q (check P₀.one t) b := by
    have h1 := definable3_forcesMem_tool P₀
    have h2 : DefTerm s.middle.carrier fun ρ ↦ check P₀.one (ρ (1 + 1)) :=
      defTerm_check P₀.one_mem (DefTerm.var (1 + 1))
    have h3 : Definable3 s.middle.carrier fun q t b ↦
        ∃ c ∈ s.middle.carrier, c = check P₀.one t ∧ ForcesMem P₀ q c b := by
      exact DefinablePred.of_iff (by zfdef [h1, h2]) fun _ _ ↦ Iff.rfl
    exact h3.of_iff fun ρ hρ ↦
      ⟨fun ⟨_, _, hc, hf⟩ ↦ by dsimp only; rwa [← hc],
        fun hf ↦ ⟨_, check_mem P₀.one_mem (hρ 1), rfl, hf⟩⟩
  have hht_fm : HThetaFormula s.middle.carrier θ (fun ρ ↦
      ForcesMemRel s.middle.carrier (ρ 0) (ρ 1) (ρ 2) (check (ρ 3) (ρ 4)) (ρ 5)) := by
    have h := HThetaFormula.of_forcesMem (M := s.middle.carrier) hθM hθReg hωθ
      (HThetaTerm.var 0) (HThetaTerm.var 1) (HThetaTerm.var 2)
      (HThetaTerm.check hθM hθReg hωθ (HThetaTerm.var 3) (HThetaTerm.var 4))
      (HThetaTerm.var 5)
    exact h
  let E_cov := ZFSet.sep (fun p ↦
    (∃ D'' ∈ TransitiveModel.powersetIn s.middle.carrier c.X,
      IsCountableIn s.middle.carrier D'' ∧
      ∀ t ∈ tuples s.middle.carrier c.X (zfNat n), Distinct (zfNat n) t →
        CaptureVertices.Avoids (zfNat n) t D'' →
        ¬ ∃ q ∈ P₀.P, P₀.Le q p ∧ ForcesMem P₀ q (check P₀.one t) B_name) ∨
    (∀ q ∈ P₀.P, P₀.Le q p →
      ∀ D'' ∈ TransitiveModel.powersetIn s.middle.carrier c.X,
        IsCountableIn s.middle.carrier D'' →
        ∃ t ∈ tuples s.middle.carrier c.X (zfNat n), Distinct (zfNat n) t ∧
          CaptureVertices.Avoids (zfNat n) t D'' ∧
          ∃ q' ∈ P₀.P, P₀.Le q' q ∧ ForcesMem P₀ q' (check P₀.one t) B_name)) P₀.P
  have hE_def : Definable1 s.middle.carrier (fun p ↦
      (∃ D'' ∈ TransitiveModel.powersetIn s.middle.carrier c.X,
        IsCountableIn s.middle.carrier D'' ∧
        ∀ t ∈ tuples s.middle.carrier c.X (zfNat n), Distinct (zfNat n) t →
          CaptureVertices.Avoids (zfNat n) t D'' →
          ¬ ∃ q ∈ P₀.P, P₀.Le q p ∧ ForcesMem P₀ q (check P₀.one t) B_name) ∨
      (∀ q ∈ P₀.P, P₀.Le q p →
        ∀ D'' ∈ TransitiveModel.powersetIn s.middle.carrier c.X,
          IsCountableIn s.middle.carrier D'' →
          ∃ t ∈ tuples s.middle.carrier c.X (zfNat n), Distinct (zfNat n) t ∧
            CaptureVertices.Avoids (zfNat n) t D'' ∧
            ∃ q' ∈ P₀.P, P₀.Le q' q ∧ ForcesMem P₀ q' (check P₀.one t) B_name)) := by
    have _ : TransitiveModel.powersetIn s.middle.carrier c.X ∈ s.middle.carrier :=
      powersetIn_mem hXM
    have _ := hTm; have _ := P₀.P_mem; have _ := P₀.le_mem; have _ := hBM
    have hle := CapturePatterns.le_def P₀
    have hfm_p : Definable2 s.middle.carrier fun q t ↦ ForcesMem P₀ q (check P₀.one t) B_name :=
      by zfdef [hdef_fm]
    unfold CaptureVertices.Avoids
    zfdef [hdef_cnt, definable_distinct, def_app, app_mem, hle, hfm_p]
  have hht_good : ∀ (M' : Set ZFSet.{u}) [TransitiveModel M']
      (hθM' : θ ∈ M') (hθReg' : IsRegularCardinalIn M' θ) (hωθ' : ZFSet.omega.{u} ∈ θ),
      HThetaFormula M' θ (fun ρ ↦
        ρ 0 ∈ ρ 1 ∧
        (∃ f ∈ heredCardLtIn M' θ, ZFSet.IsFunc (ρ 0) (ρ 2) f ∧
          ∀ a ∈ ρ 0, ∀ b ∈ ρ 0, ∀ m ∈ ρ 2,
            ZFSet.pair a m ∈ f → ZFSet.pair b m ∈ f → a = b) ∧
        ∀ t ∈ ρ 3, Distinct (ρ 4) t →
          CaptureVertices.Avoids (ρ 4) t (ρ 0) →
          ¬ ∃ q ∈ ρ 5, ZFSet.pair q (ρ 6) ∈ ρ 7 ∧
            ForcesMemRel M' (ρ 5) (ρ 7) q (check (ρ 8) t) (ρ 9)) := by
    intro M' _ hθM' hθReg' hωθ'
    have h_cnt := htheta_hasInj_rel hθM' hθReg' hωθ'
    have h_mem : HThetaFormula M' θ (fun ρ ↦ ρ 0 ∈ ρ 1) := by htheta_auto
    have h_dist : HThetaFormula M' θ (fun ρ ↦ Distinct (ρ 0) (ρ 1)) := by
      have h : HThetaFormula M' θ (fun ρ ↦ ∀ i ∈ ρ 0, ∀ j ∈ ρ 0,
          apply (ρ 1) i = apply (ρ 1) j → i = j) := by htheta_auto
      exact h.of_iff fun _ _ ↦ Iff.rfl
    have h_av : HThetaFormula M' θ (fun ρ ↦ CaptureVertices.Avoids (ρ 0) (ρ 1) (ρ 2)) := by
      have h : HThetaFormula M' θ (fun ρ ↦ ∀ i ∈ ρ 0, apply (ρ 1) i ∉ ρ 2) := by htheta_auto
      exact h.of_iff fun _ _ ↦ Iff.rfl
    have h_fm : HThetaFormula M' θ (fun ρ ↦
        ForcesMemRel M' (ρ 0) (ρ 1) (ρ 2) (check (ρ 3) (ρ 4)) (ρ 5)) :=
      HThetaFormula.of_forcesMem hθM' hθReg' hωθ'
        (HThetaTerm.var 0) (HThetaTerm.var 1) (HThetaTerm.var 2)
        (HThetaTerm.check hθM' hθReg' hωθ' (HThetaTerm.var 3) (HThetaTerm.var 4))
        (HThetaTerm.var 5)
    have h_no : HThetaFormula M' θ (fun ρ ↦
        ¬ ∃ q ∈ ρ 0, ZFSet.pair q (ρ 1) ∈ ρ 2 ∧
          ForcesMemRel M' (ρ 0) (ρ 2) q (check (ρ 3) (ρ 4)) (ρ 5)) :=
      (HThetaFormula.bex hθM' hθReg'.1 0
        ((HThetaFormula.of_poset_le hθM' hθReg'.1 (HThetaTerm.var 3) (HThetaTerm.var 0)
          (HThetaTerm.var 2)).and
         (h_fm.reindex fun | 0 => 1 | 1 => 3 | 2 => 0 | 3 => 4 | 4 => 5 | _ => 6))).not
    have h_all_t : HThetaFormula M' θ (fun ρ ↦
        ∀ t ∈ ρ 3, Distinct (ρ 4) t → CaptureVertices.Avoids (ρ 4) t (ρ 0) →
          ¬ ∃ q ∈ ρ 5, ZFSet.pair q (ρ 6) ∈ ρ 7 ∧
            ForcesMemRel M' (ρ 5) (ρ 7) q (check (ρ 8) t) (ρ 9)) :=
      HThetaFormula.ball hθM' hθReg'.1 3
        ((h_dist.reindex fun | 0 => 5 | _ => 0).imp
          ((h_av.reindex fun | 0 => 5 | 1 => 0 | _ => 1).imp
            (h_no.reindex fun | 0 => 6 | 1 => 7 | 2 => 8 | 3 => 9 | 4 => 0 | _ => 10)))
    exact h_mem.and ((h_cnt.reindex fun | 0 => 0 | _ => 2).and h_all_t)
  have hE_ht : HThetaFormula s.middle.carrier θ (fun ρ ↦
      (∃ D'' ∈ ρ 1,
        (∃ f ∈ heredCardLtIn s.middle.carrier θ, ZFSet.IsFunc D'' (ρ 2) f ∧
          ∀ a ∈ D'', ∀ b ∈ D'', ∀ m ∈ ρ 2,
            ZFSet.pair a m ∈ f → ZFSet.pair b m ∈ f → a = b) ∧
        ∀ t ∈ ρ 3, Distinct (ρ 4) t →
          CaptureVertices.Avoids (ρ 4) t D'' →
          ¬ ∃ q ∈ ρ 5, ZFSet.pair q (ρ 0) ∈ ρ 6 ∧
            ForcesMemRel s.middle.carrier (ρ 5) (ρ 6) q (check (ρ 7) t) (ρ 8)) ∨
      (∀ q ∈ ρ 5, ZFSet.pair q (ρ 0) ∈ ρ 6 →
        ∀ D'' ∈ ρ 1,
          (∃ f ∈ heredCardLtIn s.middle.carrier θ, ZFSet.IsFunc D'' (ρ 2) f ∧
            ∀ a ∈ D'', ∀ b ∈ D'', ∀ m ∈ ρ 2,
              ZFSet.pair a m ∈ f → ZFSet.pair b m ∈ f → a = b) →
          ∃ t ∈ ρ 3, Distinct (ρ 4) t ∧
            CaptureVertices.Avoids (ρ 4) t D'' ∧
            ∃ q' ∈ ρ 5, ZFSet.pair q' q ∈ ρ 6 ∧
              ForcesMemRel s.middle.carrier (ρ 5) (ρ 6) q' (check (ρ 7) t) (ρ 8))) := by
    have hg := hht_good s.middle.carrier hθM hθReg hωθ
    have h_cnt := htheta_hasInj_rel hθM hθReg hωθ
    have h_dist : HThetaFormula s.middle.carrier θ (fun ρ ↦ Distinct (ρ 0) (ρ 1)) := by
      have h : HThetaFormula s.middle.carrier θ (fun ρ ↦ ∀ i ∈ ρ 0, ∀ j ∈ ρ 0,
          apply (ρ 1) i = apply (ρ 1) j → i = j) := by htheta_auto
      exact h.of_iff fun _ _ ↦ Iff.rfl
    have h_av : HThetaFormula s.middle.carrier θ (fun ρ ↦
        CaptureVertices.Avoids (ρ 0) (ρ 1) (ρ 2)) := by
      have h : HThetaFormula s.middle.carrier θ (fun ρ ↦ ∀ i ∈ ρ 0, apply (ρ 1) i ∉ ρ 2) := by
        htheta_auto
      exact h.of_iff fun _ _ ↦ Iff.rfl
    have hL : HThetaFormula s.middle.carrier θ (fun ρ ↦
        ∃ D'' ∈ ρ 1,
          (∃ f ∈ heredCardLtIn s.middle.carrier θ, ZFSet.IsFunc D'' (ρ 2) f ∧
            ∀ a ∈ D'', ∀ b ∈ D'', ∀ m ∈ ρ 2,
              ZFSet.pair a m ∈ f → ZFSet.pair b m ∈ f → a = b) ∧
          ∀ t ∈ ρ 3, Distinct (ρ 4) t → CaptureVertices.Avoids (ρ 4) t D'' →
            ¬ ∃ q ∈ ρ 5, ZFSet.pair q (ρ 0) ∈ ρ 6 ∧
              ForcesMemRel s.middle.carrier (ρ 5) (ρ 6) q (check (ρ 7) t) (ρ 8)) :=
      (HThetaFormula.bex hθM hθReg.1 1
        (hg.reindex fun
          | 0 => 0 | 1 => 2 | 2 => 3 | 3 => 4 | 4 => 5 | 5 => 6
          | 6 => 1 | 7 => 7 | 8 => 8 | _ => 9)).of_iff fun _ _ ↦
        exists_congr fun _ ↦
          ⟨fun ⟨h1, _, h2, h3⟩ ↦ ⟨h1, h2, h3⟩, fun ⟨h1, h2, h3⟩ ↦ ⟨h1, h1, h2, h3⟩⟩
    have hR_ex : HThetaFormula s.middle.carrier θ (fun ρ ↦
        ∃ t ∈ ρ 5, Distinct (ρ 6) t ∧ CaptureVertices.Avoids (ρ 6) t (ρ 0) ∧
          ∃ q' ∈ ρ 7, ZFSet.pair q' (ρ 1) ∈ ρ 8 ∧
            ForcesMemRel s.middle.carrier (ρ 7) (ρ 8) q' (check (ρ 9) t) (ρ 10)) :=
      HThetaFormula.bex hθM hθReg.1 5
        ((h_dist.reindex fun | 0 => 7 | _ => 0).and
          ((h_av.reindex fun | 0 => 7 | 1 => 0 | _ => 1).and
            (HThetaFormula.bex hθM hθReg.1 8
              ((HThetaFormula.of_poset_le hθM hθReg.1 (HThetaTerm.var 10) (HThetaTerm.var 0)
                (HThetaTerm.var 3)).and
               (hht_fm.reindex fun | 0 => 9 | 1 => 10 | 2 => 0 | 3 => 11 | 4 => 1 | _ => 12)))))
    have hR : HThetaFormula s.middle.carrier θ (fun ρ ↦
        ∀ q ∈ ρ 5, ZFSet.pair q (ρ 0) ∈ ρ 6 →
          ∀ D'' ∈ ρ 1,
            (∃ f ∈ heredCardLtIn s.middle.carrier θ, ZFSet.IsFunc D'' (ρ 2) f ∧
              ∀ a ∈ D'', ∀ b ∈ D'', ∀ m ∈ ρ 2,
                ZFSet.pair a m ∈ f → ZFSet.pair b m ∈ f → a = b) →
            ∃ t ∈ ρ 3, Distinct (ρ 4) t ∧ CaptureVertices.Avoids (ρ 4) t D'' ∧
              ∃ q' ∈ ρ 5, ZFSet.pair q' q ∈ ρ 6 ∧
                ForcesMemRel s.middle.carrier (ρ 5) (ρ 6) q' (check (ρ 7) t) (ρ 8)) :=
      HThetaFormula.ball hθM hθReg.1 5
        ((HThetaFormula.of_poset_le hθM hθReg.1 (HThetaTerm.var 7) (HThetaTerm.var 0)
          (HThetaTerm.var 1)).imp
          (HThetaFormula.ball hθM hθReg.1 2
            ((h_cnt.reindex fun | 0 => 0 | _ => 4).imp hR_ex)))
    exact hL.or hR
  have hE_N : E_cov ∈ N :=
    elem_sep_mem_of_HTheta_def hθM hθReg hωθ hEl hP₀N hE_ht hE_def
      [TransitiveModel.powersetIn s.middle.carrier c.X, ZFSet.omega.{u},
       tuples s.middle.carrier c.X (zfNat n), zfNat n, P₀.P, P₀.le, P₀.one, B_name]
      (by simp [hpowXN, hωN, hTN,
        elemSubmodel_countable_subset hθM hθReg hωθ hEl hωN isCountableIn_omega hnw,
        hP₀N, hL₀N, h1₀N, hBN])
      (fun p _ ↦ by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ, forcesMemRel_iff P₀]
        refine or_congr ?_ (forall₂_congr fun q _ ↦ imp_congr_right fun _ ↦ ?_)
        · refine exists_congr fun D'' ↦ and_congr_right fun hD''P ↦ ?_
          have ⟨hD''m, hD''X⟩ := (mem_powersetIn hXM).mp hD''P
          exact and_congr
            (isCountableIn_iff_htheta hθM hθReg hωθ (hEl.1 hXN) hD''m hD''X).symm Iff.rfl
        · refine forall₂_congr fun D'' hD''P ↦ ?_
          have ⟨hD''m, hD''X⟩ := (mem_powersetIn hXM).mp hD''P
          exact imp_congr_left
            (isCountableIn_iff_htheta hθM hθReg hωθ (hEl.1 hXN) hD''m hD''X).symm)
  have hE_dense : P₀.IsDense E_cov := fun p hp ↦ by
    by_cases hc : ∃ q ∈ P₀.P, P₀.Le q p ∧
        ∃ D'' ∈ TransitiveModel.powersetIn s.middle.carrier c.X,
          IsCountableIn s.middle.carrier D'' ∧
          ∀ t ∈ tuples s.middle.carrier c.X (zfNat n), Distinct (zfNat n) t →
            CaptureVertices.Avoids (zfNat n) t D'' →
            ¬ ∃ q' ∈ P₀.P, P₀.Le q' q ∧ ForcesMem P₀ q' (check P₀.one t) B_name
    · obtain ⟨q, hq, hqp, hD''⟩ := hc
      exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, .inl hD''⟩, hqp⟩
    · refine ⟨p, ZFSet.mem_sep.mpr ⟨hp, .inr fun q hq hqp D'' hD''P hD''c ↦ ?_⟩,
        P₀.le_refl p hp⟩
      by_contra hno; push Not at hno
      exact hc ⟨q, hq, hqp, D'', hD''P, hD''c, fun t ht htd hav ⟨q', hq', hq'q, hF⟩ ↦
        hno t ht htd hav q' hq' hq'q hF⟩
  obtain ⟨p, hpGN, hpE⟩ := hG₀N.meets_dense E_cov hE_N hE_dense
  rcases (ZFSet.mem_sep.mp hpE).2 with hD'' | hall
  · have hD''_N : ∃ D'' ∈ N, D'' ∈ TransitiveModel.powersetIn s.middle.carrier c.X ∧
        IsCountableIn s.middle.carrier D'' ∧
        ∀ t ∈ tuples s.middle.carrier c.X (zfNat n), Distinct (zfNat n) t →
          CaptureVertices.Avoids (zfNat n) t D'' →
          ¬ ∃ q ∈ P₀.P, P₀.Le q p ∧ ForcesMem P₀ q (check P₀.one t) B_name := by
      have hht_w : HThetaFormula s.middle.carrier θ (fun ρ ↦
          ρ 0 ∈ ρ 1 ∧
          (∃ f ∈ heredCardLtIn s.middle.carrier θ, ZFSet.IsFunc (ρ 0) (ρ 2) f ∧
            ∀ a ∈ ρ 0, ∀ b ∈ ρ 0, ∀ m ∈ ρ 2,
              ZFSet.pair a m ∈ f → ZFSet.pair b m ∈ f → a = b) ∧
          ∀ t ∈ ρ 3, Distinct (ρ 4) t →
            CaptureVertices.Avoids (ρ 4) t (ρ 0) →
            ¬ ∃ q ∈ ρ 5, ZFSet.pair q (ρ 6) ∈ ρ 7 ∧
              ForcesMemRel s.middle.carrier (ρ 5) (ρ 7) q (check (ρ 8) t) (ρ 9)) :=
        hht_good s.middle.carrier hθM hθReg hωθ
      have hznN : zfNat.{u} n ∈ N :=
        elemSubmodel_countable_subset hθM hθReg hωθ hEl hωN isCountableIn_omega hnw
      obtain ⟨D'', hD''N, hD''sat⟩ := elem_witness_of_HTheta hθM hθReg hωθ hEl hht_w
        (l := [TransitiveModel.powersetIn s.middle.carrier c.X, ZFSet.omega.{u},
         tuples s.middle.carrier c.X (zfNat n), zfNat n, P₀.P, p, P₀.le, P₀.one, B_name])
        (by simp [hpowXN, hωN, hTN, hznN, hP₀N, hpGN.2, hL₀N, h1₀N, hBN])
        ⟨c.X, hXN⟩ (by
          obtain ⟨D'', hD''P, hD''c, hD''p⟩ := hD''
          have ⟨hD''m, hD''X⟩ := (mem_powersetIn hXM).mp hD''P
          refine ⟨D'', hH _ hpowX hD''P, ?_⟩
          simp only [envCons_zero, envCons_succ, envOfList,
            List.getD_cons_zero, List.getD_cons_succ, forcesMemRel_iff P₀]
          exact ⟨hD''P,
            (isCountableIn_iff_htheta hθM hθReg hωθ (hEl.1 hXN) hD''m hD''X).mp hD''c, hD''p⟩)
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ, forcesMemRel_iff P₀] at hD''sat
      have ⟨hD''m, hD''X⟩ := (mem_powersetIn hXM).mp hD''sat.1
      exact ⟨D'', hD''N, hD''sat.1,
        (isCountableIn_iff_htheta hθM hθReg hωθ (hEl.1 hXN) hD''m hD''X).mpr hD''sat.2.1,
        hD''sat.2.2⟩
    obtain ⟨D'', hD''N, _, hD''c, hD''p⟩ := hD''_N
    have hD''subN : D'' ⊆ N := elemSubmodel_countable_subset hθM hθReg hωθ hEl hD''N hD''c
    intro hxB
    obtain ⟨q, hqG, hF⟩ := (truth_mem hG₀ (check_mem P₀.one_mem
      (TransitiveModel.trans hTm hx)) hBM
      (isName_check P₀.one_mem_P x) hBName).mp (by rwa [val_check hG₀.one_mem x])
    obtain ⟨r, hrG, hrq, hrp⟩ := hG₀.directed hqG hpGN.1
    exact hD''p x hx hxd (fun i hi hm ↦ hxN i hi (hD''subN hm))
      ⟨r, hG₀.subset hrG, hrp, ForcesMem.mono hF hrq⟩
  · exfalso
    obtain ⟨p₀, hp₀G, D'', hD''P, hD''c, hD''p⟩ := hleft_hit
    obtain ⟨r, hrG, hrp, hrp₀⟩ := hG₀.directed hpGN.1 hp₀G
    obtain ⟨t, ht, htd, hav, q', hq', hq'r, hF⟩ := hall r (hG₀.subset hrG) hrp D'' hD''P hD''c
    exact hD''p t ht htd hav ⟨q', hq', hq'r.trans hrp₀, hF⟩

/-! ### 4. `CodeDecRel`, `exists_codeDec_in_N`, and `readMatches_any_code` -/

/-- A nice `P₀`-name for a subset `C ⊆ codeBase (zfNat n)`: pairs `(t, w)` with
`t ∈ codeBase (zfNat n)` and `w ∈ P₀.P`. -/
def ForcesInNice {M : Set ZFSet.{u}} [TransitiveModel M] (P₀ : ForcingPoset M)
    (C_nice p t : ZFSet.{u}) : Prop :=
  p ∈ P₀.P ∧ ∀ q ∈ P₀.P, P₀.Le q p →
    ∃ q' ∈ P₀.P, P₀.Le q' q ∧ ∃ w ∈ P₀.P, P₀.Le q' w ∧ ZFSet.pair t w ∈ C_nice

/-- Monotonicity of `ForcesInNice`. -/
theorem ForcesInNice.mono {M : Set ZFSet.{u}} [TransitiveModel M] {P₀ : ForcingPoset M}
    {C_nice p p' t : ZFSet.{u}} (h : ForcesInNice P₀ C_nice p t)
    (hp' : p' ∈ P₀.P) (hle : P₀.Le p' p) :
    ForcesInNice P₀ C_nice p' t :=
  ⟨hp', fun q hq hqp' ↦ h.2 q hq (hqp'.trans hle)⟩

/-- For a nice name `C_nice` extracted from `C_name`, `t ∈ val G₀ C_name`
iff some `w ∈ G₀` has `ZFSet.pair t w ∈ C_nice`. -/
def niceOfCodeName (P₀ : ForcingPoset s.middle.carrier) (n : ℕ) (C_name : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ t ∈ codeBase (zfNat n), ∃ w ∈ P₀.P,
      z = ZFSet.pair t w ∧ ForcesMem P₀ w (check P₀.one t) C_name)
    (ZFSet.prod (codeBase (zfNat n)) P₀.P)

/-- `ForcesInNice` on `niceOfCodeName` holds iff `ForcesMem` holds on `C_name`. -/
theorem forcesInNice_niceOfCodeName_iff (P₀ : ForcingPoset s.middle.carrier)
    {n : ℕ} {C_name p t : ZFSet.{u}}
    (_hCm : C_name ∈ s.middle.carrier) (_hCN : IsName P₀.P C_name)
    (ht : t ∈ codeBase (zfNat n)) (hp : p ∈ P₀.P) :
    ForcesInNice P₀ (niceOfCodeName P₀ n C_name) p t ↔
      ForcesMem P₀ p (check P₀.one t) C_name := by
  have htm : t ∈ s.middle.carrier :=
    TransitiveModel.trans (codeBase_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega n))) ht
  constructor
  · rintro ⟨_, hden⟩
    refine ForcesMem.of_dense hp fun q hq hqp ↦ ?_
    obtain ⟨q', hq', hq'q, w, _, hq'w, hmem⟩ := hden q hq hqp
    obtain ⟨_, _, _, _, _, heq, hF⟩ := ZFSet.mem_sep.mp hmem
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
    exact ⟨q', hq', hq'q, ForcesMem.mono hF hq'w⟩
  · intro hF
    exact ⟨hp, fun q hq hqp ↦
      ⟨q, hq, P₀.le_refl q hq, q, hq, P₀.le_refl q hq,
        ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ht, hq⟩, t, ht, q, hq, rfl,
          ForcesMem.mono hF hqp⟩⟩⟩

/-- Semantic truth of `niceOfCodeName` in any `s.middle`-generic extension. -/
theorem mem_val_iff_niceOfCodeName (P₀ : ForcingPoset s.middle.carrier)
    {n : ℕ} {C_name t : ZFSet.{u}} {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric P₀ G₀)
    (hCm : C_name ∈ s.middle.carrier) (hCN : IsName P₀.P C_name)
    (ht : t ∈ codeBase (zfNat n)) :
    t ∈ val G₀ C_name ↔
      ∃ p ∈ G₀, ForcesInNice P₀ (niceOfCodeName P₀ n C_name) p t := by
  have htm : t ∈ s.middle.carrier :=
    TransitiveModel.trans (codeBase_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega n))) ht
  rw [show t ∈ val G₀ C_name ↔ val G₀ (check P₀.one t) ∈ val G₀ C_name by
      rw [val_check hG₀.one_mem t],
    truth_mem hG₀ (check_mem P₀.one_mem htm) hCm (isName_check P₀.one_mem_P t) hCN]
  exact exists_congr fun p ↦ and_congr_right fun hpG ↦
    (forcesInNice_niceOfCodeName_iff P₀ hCm hCN ht (hG₀.subset hpG)).symm

/-- Bounded decision relation for a nice Borel code name `C_nice` on `Pₙ`
relative to an embedding `emb : CompleteEmbedding P₀ Pₙ` and base condition `p₀ ∈ P₀.P`. -/
structure CodeDecRel (s : WideSource.{u}) (c : Construction s.ground.carrier) (δ : ZFSet.{u})
    {P₀ Pₙ : ForcingPoset s.middle.carrier} (emb : CompleteEmbedding P₀ Pₙ)
    (n : ℕ) (C_nice p₀ Hpos Hneg : ZFSet.{u}) : Prop where
  /-- `Hpos ⊆ finSeqs ω × Pₙ.P`. -/
  pos_sub : Hpos ⊆ ZFSet.prod (finSeqs ZFSet.omega.{u}) Pₙ.P
  /-- `Hneg ⊆ finSeqs ω × Pₙ.P`. -/
  neg_sub : Hneg ⊆ ZFSet.prod (finSeqs ZFSet.omega.{u}) Pₙ.P
  /-- Disjointness of `Hpos` and `Hneg`. -/
  disj : ∀ pr ∈ Hpos, pr ∉ Hneg
  /-- Downward closure of `Hpos` in the condition coordinate. -/
  pos_down : ∀ t r r', ZFSet.pair t r ∈ Hpos → r' ∈ Pₙ.P → Pₙ.Le r' r → ZFSet.pair t r' ∈ Hpos
  /-- Downward closure of `Hneg` in the condition coordinate. -/
  neg_down : ∀ t r r', ZFSet.pair t r ∈ Hneg → r' ∈ Pₙ.P → Pₙ.Le r' r → ZFSet.pair t r' ∈ Hneg
  /-- Cylinder leaf clause (guarded by `Hpos ∪ Hneg` to avoid junk nodes outside `dom E`). -/
  leaf : ∀ t ∈ finSeqs ZFSet.omega.{u}, ∀ i ∈ zfNat.{u} n,
    ∀ j ∈ ZFSet.omega.{u}, ∀ k ∈ ZFSet.omega.{u},
    ∀ p ∈ P₀.P, ForcesInNice P₀ C_nice p
      (ZFSet.pair t (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j k)))) →
    ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
      ZFSet.pair a u ∈ Pₙ.P → Pₙ.Le (ZFSet.pair a u) (apply emb.fn p) →
      (ZFSet.pair t (ZFSet.pair a u) ∈ Hpos ∨ ZFSet.pair t (ZFSet.pair a u) ∈ Hneg) →
      (ZFSet.pair t (ZFSet.pair a u) ∈ Hpos → a ∈ leafPos s c n i j k) ∧
      (ZFSet.pair t (ZFSet.pair a u) ∈ Hneg → a ∈ leafNeg s c n i j k)
  /-- Complement clause (guarded on `←` by `Hpos ∪ Hneg` to stay inside `dom E`). -/
  compl : ∀ t ∈ finSeqs ZFSet.omega.{u}, ∀ p ∈ P₀.P,
    ForcesInNice P₀ C_nice p (ZFSet.pair t (zfNat 0)) →
    ∀ r ∈ Pₙ.P, Pₙ.Le r (apply emb.fn p) →
      (ZFSet.pair t r ∈ Hpos → ZFSet.pair (snocSeq t (zfNat 0)) r ∈ Hneg) ∧
      (ZFSet.pair t r ∈ Hneg → ZFSet.pair (snocSeq t (zfNat 0)) r ∈ Hpos) ∧
      ((ZFSet.pair t r ∈ Hpos ∨ ZFSet.pair t r ∈ Hneg) →
        (ZFSet.pair (snocSeq t (zfNat 0)) r ∈ Hneg → ZFSet.pair t r ∈ Hpos) ∧
        (ZFSet.pair (snocSeq t (zfNat 0)) r ∈ Hpos → ZFSet.pair t r ∈ Hneg))
  /-- Countable union clause (guarded on `←` by `Hpos ∪ Hneg` to stay inside `dom E`). -/
  union : ∀ t ∈ finSeqs ZFSet.omega.{u}, ∀ p ∈ P₀.P,
    ForcesInNice P₀ C_nice p (ZFSet.pair t (zfNat 1)) →
    ∀ r ∈ Pₙ.P, Pₙ.Le r (apply emb.fn p) →
      (ZFSet.pair t r ∈ Hpos → ∀ q ∈ Pₙ.P, Pₙ.Le q r →
        ∃ q' ∈ Pₙ.P, Pₙ.Le q' q ∧ ∃ k ∈ ZFSet.omega.{u},
          ZFSet.pair (snocSeq t k) q' ∈ Hpos) ∧
      ((ZFSet.pair t r ∈ Hpos ∨ ZFSet.pair t r ∈ Hneg) →
        (∃ k ∈ ZFSet.omega.{u}, ZFSet.pair (snocSeq t k) r ∈ Hpos) →
        ZFSet.pair t r ∈ Hpos) ∧
      (ZFSet.pair t r ∈ Hneg → ∀ k ∈ ZFSet.omega.{u}, ∀ q ∈ Pₙ.P, Pₙ.Le q r →
        ZFSet.pair (snocSeq t k) q ∉ Hpos)
  /-- Denseness at the root `∅` below `emb p₀`. -/
  dense_root : ∀ r ∈ Pₙ.P, Pₙ.Le r (apply emb.fn p₀) →
    ∃ r' ∈ Pₙ.P, Pₙ.Le r' r ∧
      (ZFSet.pair ∅ r' ∈ Hpos ∨ ZFSet.pair ∅ r' ∈ Hneg)
  /-- Denseness propagates to children of union nodes. -/
  dense_union_child : ∀ t ∈ finSeqs ZFSet.omega.{u}, ∀ r ∈ Pₙ.P,
    (ZFSet.pair t r ∈ Hpos ∨ ZFSet.pair t r ∈ Hneg) →
    ∀ k ∈ ZFSet.omega.{u}, ∀ p ∈ P₀.P, P₀.Le p p₀ → Pₙ.Le r (apply emb.fn p) →
      ForcesInNice P₀ C_nice p (ZFSet.pair t (zfNat 1)) →
      ∀ q ∈ Pₙ.P, Pₙ.Le q r →
        ∃ q' ∈ Pₙ.P, Pₙ.Le q' q ∧
          (ZFSet.pair (snocSeq t k) q' ∈ Hpos ∨ ZFSet.pair (snocSeq t k) q' ∈ Hneg)

set_option linter.longDeclaration false in
/-- Semantic soundness and agreement with `G_x` at any decided node `t ∈ dom E`
(and hence at the root `∅`) for any `CodeDecRel` pair `(Hpos, Hneg) ∈ N`,
by well-founded induction on the ordinal rank `apply rk t`. -/
theorem codeDec_sound_and_elem_iff
    {S : RemapStageData s c P_tag δ}
    {params : ZFSet.{u}} {gm : GoodCutModel s θ} (mp : ModelParams S params gm)
    (h1_0N : (S.iters 0).poset.one ∈ gm.middleSubmodel)
    (h0N : (∅ : ZFSet.{u}) ∈ gm.middleSubmodel)
    {n : ℕ} {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric (S.iters 0).poset G₀)
    {x : ZFSet.{u}} (hx : x ∈ tuples s.middle.carrier c.X (zfNat n))
    {G_x : Set ZFSet.{u}} (hGx : IsElemGeneric (S.iters n).poset gm.middleSubmodel G_x)
    (hBase : MatchesBase S n gm.middleSubmodel x G_x)
    {emb : CompleteEmbedding (S.iters 0).poset (S.iters n).poset}
    (hExt : ∀ p ∈ (S.iters 0).poset.P, p ∈ gm.middleSubmodel →
      (p ∈ G₀ ↔ ∃ r ∈ G_x, (S.iters n).poset.Le r (apply emb.fn p)))
    {C_name p₀ Hpos Hneg E α rk : ZFSet.{u}}
    (hCN : C_name ∈ gm.middleSubmodel) (hCName : IsName (S.iters 0).poset.P C_name)
    (hp₀G : p₀ ∈ G₀)
    (hDec : CodeDecRel s c δ emb n
      (niceOfCodeName (S.iters 0).poset n C_name) p₀ Hpos Hneg)
    (hEval : IsCodeEval (s.middle.extend (S.iters 0).poset hG₀).carrier
      (cantorRealsIn (s.middle.extend (S.iters 0).poset hG₀).carrier)
      (zfNat n) (val G₀ C_name) E α rk)
    (hC_sub : val G₀ C_name ⊆ codeBase (zfNat n))
    (hmem_tag_N : ∀ u ∈ val G₀ C_name, u ∈ gm.middleSubmodel)
    (hsep_D₀ : ∀ u ∈ gm.middleSubmodel,
      ZFSet.sep (fun q ↦ (S.iters 0).poset.Le q p₀ ∧
        (ForcesInNice (S.iters 0).poset (niceOfCodeName (S.iters 0).poset n C_name) q u ∨
         ∀ q' ∈ (S.iters 0).poset.P, (S.iters 0).poset.Le q' q →
           ¬ ForcesInNice (S.iters 0).poset (niceOfCodeName (S.iters 0).poset n C_name) q' u) ∨
        ¬ (S.iters 0).poset.Compat q p₀) (S.iters 0).poset.P ∈ gm.middleSubmodel)
    (hsep_hit : ∀ t ∈ finSeqs ZFSet.omega.{u}, ∀ ep ∈ gm.middleSubmodel,
      ZFSet.sep (fun r ↦ ¬ (S.iters n).poset.Compat r ep ∨
        ZFSet.pair t r ∈ Hpos ∨ ZFSet.pair t r ∈ Hneg) (S.iters n).poset.P ∈ gm.middleSubmodel)
    (hsep_wit : ∀ t ∈ finSeqs ZFSet.omega.{u}, ∀ w₀ ∈ gm.middleSubmodel,
      ZFSet.sep (fun q ↦ ¬ (S.iters n).poset.Compat q w₀ ∨
        ∃ k ∈ ZFSet.omega.{u}, ZFSet.pair (snocSeq t k) q ∈ Hpos) (S.iters n).poset.P ∈
        gm.middleSubmodel) :
    ∀ t ∈ dom E,
      (∃ r ∈ G_x, ZFSet.pair t r ∈ Hpos ∨ ZFSet.pair t r ∈ Hneg) →
      (x ∈ apply E t ↔ ∃ r ∈ G_x, ZFSet.pair t r ∈ Hpos) ∧
      (x ∉ apply E t ↔ ∃ r ∈ G_x, ZFSet.pair t r ∈ Hneg) := by
  let P₀ := (S.iters 0).poset
  let Pₙ := (S.iters n).poset
  let C_nice := niceOfCodeName P₀ n C_name
  let N := gm.middleSubmodel
  have hθM := s.ground_sub gm.theta_mem
  have hθReg := mp.theta_reg_M
  have h1θ := mp.aleph1_lt_theta
  have hωθ := omega_mem_of_aleph1_mem hθReg h1θ
  have hEl := mp.elem.2.2
  have hCM : C_name ∈ s.middle.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hCN)).1
  have hX_cantor : c.X ⊆ cantorRealsIn s.middle.carrier := (baseTowerLift s c).X_sub_cantor
  have hx_c : x ∈ tuples s.middle.carrier (cantorRealsIn s.middle.carrier) (zfNat n) := by
    have hxf := (mem_tuples (s.ground_sub c.mem_X) (zfNat_mem_omega n)).mp hx
    exact (mem_tuples cantorRealsIn_mem (zfNat_mem_omega n)).mpr ⟨fun z hz ↦ by
      obtain ⟨i, hi, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hxf.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hi, hX_cantor hy⟩, hxf.2⟩
  have hx_W₀ : x ∈ tuples (s.middle.extend (S.iters 0).poset hG₀).carrier
      (cantorRealsIn (s.middle.extend (S.iters 0).poset hG₀).carrier) (zfNat n) := by
    have : TransitiveModel (genericExtension s.middle.carrier (S.iters 0).poset.P G₀) :=
      inferInstanceAs (TransitiveModel (s.middle.extend (S.iters 0).poset hG₀).carrier)
    have hxf := (mem_tuples cantorRealsIn_mem (zfNat_mem_omega n)).mp hx_c
    exact (mem_tuples cantorRealsIn_mem (zfNat_mem_omega n)).mpr ⟨fun z hz ↦ by
      obtain ⟨i, hi, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hxf.1 hz)
      exact ZFSet.pair_mem_prod.mpr
        ⟨hi, cantorRealsIn_sub_of_subset
          (subset_genericExtension (S.iters 0).poset hG₀.one_mem) hy⟩, hxf.2⟩
  have hG₀N := elem_generic_inter hθM hθReg h1θ hEl (S.cccs 0)
    (mp.iterP_mem 0) (mp.iterLe_mem 0) h1_0N hG₀
  have hlift_tag : ∀ {u : ZFSet.{u}}, u ∈ codeBase (zfNat n) → u ∈ val G₀ C_name →
      ∃ p ∈ G₀, p ∈ N ∧ P₀.Le p p₀ ∧ ForcesInNice P₀ C_nice p u ∧
      ∃ r_p ∈ G_x, Pₙ.Le r_p (apply emb.fn p) := by
    intro u hu_cb huC
    obtain ⟨p₁, hp₁G, hF₁⟩ := (mem_val_iff_niceOfCodeName P₀ hG₀ hCM hCName hu_cb).mp huC
    obtain ⟨p₂, hp₂G, hp₂1, hp₂0⟩ := hG₀.directed hp₁G hp₀G
    have hF₂ := hF₁.mono (hG₀.subset hp₂G) hp₂1
    have hDN := hsep_D₀ u (hmem_tag_N u huC)
    have hDD : P₀.IsDense (ZFSet.sep (fun q ↦ P₀.Le q p₀ ∧
        (ForcesInNice P₀ C_nice q u ∨
         ∀ q' ∈ P₀.P, P₀.Le q' q → ¬ ForcesInNice P₀ C_nice q' u) ∨
        ¬ P₀.Compat q p₀) P₀.P) := fun q hq ↦ by
      by_cases hc : P₀.Compat q p₀
      · obtain ⟨w, hw, hwq, hwp₀⟩ := hc
        by_cases hf : ∃ w' ∈ P₀.P, P₀.Le w' w ∧ ForcesInNice P₀ C_nice w' u
        · obtain ⟨w', hw', hw'w, hF'⟩ := hf
          exact ⟨w', ZFSet.mem_sep.mpr ⟨hw', Or.inl ⟨hw'w.trans hwp₀, Or.inl hF'⟩⟩, hw'w.trans hwq⟩
        · push Not at hf
          exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, Or.inl ⟨hwp₀, Or.inr hf⟩⟩, hwq⟩
      · exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, Or.inr hc⟩, P₀.le_refl q hq⟩
    obtain ⟨p, hpGN, hpD⟩ := hG₀N.meets_dense _ hDN hDD
    rcases (ZFSet.mem_sep.mp hpD).2 with ⟨hpp₀, hF | hno⟩ | hnc
    · obtain ⟨r_p, hr_pG, hr_p_le⟩ := (hExt p (hG₀.subset hpGN.1) hpGN.2).mp hpGN.1
      exact ⟨p, hpGN.1, hpGN.2, hpp₀, hF, r_p, hr_pG, hr_p_le⟩
    · exfalso
      obtain ⟨w, hwG, hwp, hwp₂⟩ := hG₀.directed hpGN.1 hp₂G
      exact hno w (hG₀.subset hwG) hwp (hF₂.mono (hG₀.subset hwG) hwp₂)
    · exact (hnc (hG₀.compat hpGN.1 hp₀G)).elim
  have hmain : ∀ β, ∀ t ∈ dom E, apply rk t = β →
      (∃ r ∈ G_x, ZFSet.pair t r ∈ Hpos ∨ ZFSet.pair t r ∈ Hneg) →
      (x ∈ apply E t ↔ ∃ r ∈ G_x, ZFSet.pair t r ∈ Hpos) ∧
      (x ∉ apply E t ↔ ∃ r ∈ G_x, ZFSet.pair t r ∈ Hneg) := by
    intro β
    induction β using ZFSet.inductionOn with
    | h β ih =>
      intro t ht hβ ⟨r_hit, hr_hitG, hhit⟩
      have htf : t ∈ finSeqs ZFSet.omega.{u} := by
        rcases hEval.node t ht with ⟨_, _, _, _, _, _, hc, _⟩ |
          ⟨hc, _, _, _⟩ | ⟨hc, _, _⟩ <;> exact (ZFSet.pair_mem_prod.mp (hC_sub hc)).1
      rcases hEval.node t ht with ⟨i, hi, j, hj, k, hk, hc, hEt⟩ |
        ⟨hc, hch, hrk, hEt⟩ | ⟨hc, hch, hEt⟩
      · obtain ⟨p, hpG, _, _, hFp, r_p, hr_pG, hr_p_le⟩ := hlift_tag (hC_sub hc) hc
        have hcyl : x ∈ apply E t ↔ apply (apply x i) j = k := by
          rw [hEt, cylSet, ZFSet.mem_sep]; exact ⟨And.right, fun h ↦ ⟨hx_W₀, h⟩⟩
        have h0_pool : (∅ : ZFSet.{u}) ∈ s.base.pool δ := mem_pool.mpr (s.base.empty_valid δ)
        have hpos_imp : ∀ r ∈ G_x, ZFSet.pair t r ∈ Hpos → x ∈ apply E t := by
          intro r hrG hrH
          obtain ⟨w, hwG, hwr, hwrp⟩ := hGx.directed hrG hr_pG
          obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp ((hGx.subset _ hwG).1)
          have haN := (elemSubmodel_pair_proj_mem hθM hθReg hEl ((hGx.subset _ hwG).2)).1
          have hwp := hDec.pos_down t r _ hrH ((hGx.subset _ hwG).1) hwr
          have ha_l := (hDec.leaf t htf i hi j hj k hk p (hG₀.subset hpG) hFp
            a ha u hu ((hGx.subset _ hwG).1) (hwrp.trans hr_p_le) (Or.inl hwp)).1 hwp
          have hle_a0 : Pₙ.Le (ZFSet.pair a u) (ZFSet.pair a ∅) :=
            (S.iters n).le_iff.mpr ⟨ha, hu, ha, h0_pool, (extraZeroLift s c n).le_refl a ha,
              (S.iters n).extends_of_subset ha (mem_pool.mp hu) (s.base.empty_valid δ)
                fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
          have ha0G := hGx.upward hwG (ZFSet.pair_mem_prod.mpr ⟨ha, h0_pool⟩)
            (elemSubmodel_pair_mem hθM hθReg hωθ hEl haN h0N) hle_a0
          exact hcyl.mpr ((leaf_sound_on hi hj hx_c ((hBase a ha haN).mp ha0G)).1 ha_l)
        have hneg_imp : ∀ r ∈ G_x, ZFSet.pair t r ∈ Hneg → x ∉ apply E t := by
          intro r hrG hrH hm
          obtain ⟨w, hwG, hwr, hwrp⟩ := hGx.directed hrG hr_pG
          obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp ((hGx.subset _ hwG).1)
          have haN := (elemSubmodel_pair_proj_mem hθM hθReg hEl ((hGx.subset _ hwG).2)).1
          have hwn := hDec.neg_down t r _ hrH ((hGx.subset _ hwG).1) hwr
          have ha_l := (hDec.leaf t htf i hi j hj k hk p (hG₀.subset hpG) hFp
            a ha u hu ((hGx.subset _ hwG).1) (hwrp.trans hr_p_le) (Or.inr hwn)).2 hwn
          have hle_a0 : Pₙ.Le (ZFSet.pair a u) (ZFSet.pair a ∅) :=
            (S.iters n).le_iff.mpr ⟨ha, hu, ha, h0_pool, (extraZeroLift s c n).le_refl a ha,
              (S.iters n).extends_of_subset ha (mem_pool.mp hu) (s.base.empty_valid δ)
                fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
          have ha0G := hGx.upward hwG (ZFSet.pair_mem_prod.mpr ⟨ha, h0_pool⟩)
            (elemSubmodel_pair_mem hθM hθReg hωθ hEl haN h0N) hle_a0
          exact (leaf_sound_on hi hj hx_c ((hBase a ha haN).mp ha0G)).2 ha_l (hcyl.mp hm)
        exact ⟨⟨fun hm ↦ hhit.elim (fun h ↦ ⟨r_hit, hr_hitG, h⟩)
            (fun h ↦ (hneg_imp r_hit hr_hitG h hm).elim),
          fun ⟨r, hrG, hrH⟩ ↦ hpos_imp r hrG hrH⟩,
          ⟨fun hnm ↦ hhit.elim (fun h ↦ (hnm (hpos_imp r_hit hr_hitG h)).elim)
            (fun h ↦ ⟨r_hit, hr_hitG, h⟩),
          fun ⟨r, hrG, hrH⟩ ↦ hneg_imp r hrG hrH⟩⟩
      · obtain ⟨p, hpG, _, _, hFp, r_p, hr_pG, hr_p_le⟩ := hlift_tag (hC_sub hc) hc
        obtain ⟨w₀, hw₀G, hw₀h, hw₀p⟩ := hGx.directed hr_hitG hr_pG
        have hch_dec : ∃ r ∈ G_x,
            ZFSet.pair (snocSeq t (zfNat 0)) r ∈ Hpos ∨
            ZFSet.pair (snocSeq t (zfNat 0)) r ∈ Hneg :=
          ⟨w₀, hw₀G, hhit.elim
            (fun h ↦ Or.inr ((hDec.compl t htf p (hG₀.subset hpG) hFp w₀ ((hGx.subset _ hw₀G).1)
              (hw₀p.trans hr_p_le)).1 (hDec.pos_down t r_hit w₀ h ((hGx.subset _ hw₀G).1) hw₀h)))
            (fun h ↦ Or.inl ((hDec.compl t htf p (hG₀.subset hpG) hFp w₀ ((hGx.subset _ hw₀G).1)
              (hw₀p.trans hr_p_le)).2.1 (hDec.neg_down t r_hit w₀ h ((hGx.subset _ hw₀G).1) hw₀h)))⟩
        obtain ⟨ihp, ihn⟩ := ih _ (hβ ▸ hrk) _ hch rfl hch_dec
        have hcmp : x ∈ apply E t ↔ x ∉ apply E (snocSeq t (zfNat 0)) := by
          rw [hEt, CaptureTraces.neg, ZFSet.mem_sep]; exact ⟨And.right, fun h ↦ ⟨hx_W₀, h⟩⟩
        have hw₀_dec : ZFSet.pair t w₀ ∈ Hpos ∨ ZFSet.pair t w₀ ∈ Hneg :=
          hhit.elim (fun h ↦ Or.inl (hDec.pos_down t r_hit w₀ h ((hGx.subset _ hw₀G).1) hw₀h))
            (fun h ↦ Or.inr (hDec.neg_down t r_hit w₀ h ((hGx.subset _ hw₀G).1) hw₀h))
        refine ⟨⟨fun hm ↦ ?_, fun ⟨r, hrG, hrH⟩ ↦ ?_⟩,
          ⟨fun hnm ↦ ?_, fun ⟨r, hrG, hrH⟩ ↦ ?_⟩⟩
        · obtain ⟨r, hrG, hrN⟩ := ihn.mp (hcmp.mp hm)
          obtain ⟨w, hwG, hwr, hww₀⟩ := hGx.directed hrG hw₀G
          have hwd := hw₀_dec.imp
            (fun h ↦ hDec.pos_down t w₀ w h ((hGx.subset _ hwG).1) hww₀)
            (fun h ↦ hDec.neg_down t w₀ w h ((hGx.subset _ hwG).1) hww₀)
          exact ⟨w, hwG, ((hDec.compl t htf p (hG₀.subset hpG) hFp w ((hGx.subset _ hwG).1)
            ((hww₀.trans hw₀p).trans hr_p_le)).2.2 hwd).1
            (hDec.neg_down _ r w hrN ((hGx.subset _ hwG).1) hwr)⟩
        · obtain ⟨w, hwG, hwr, hwrp⟩ := hGx.directed hrG hr_pG
          exact hcmp.mpr (ihn.mpr ⟨w, hwG, (hDec.compl t htf p (hG₀.subset hpG) hFp
            w ((hGx.subset _ hwG).1) (hwrp.trans hr_p_le)).1
            (hDec.pos_down t r w hrH ((hGx.subset _ hwG).1) hwr)⟩)
        · obtain ⟨r, hrG, hrP⟩ := ihp.mp (not_not.mp (mt hcmp.mpr hnm))
          obtain ⟨w, hwG, hwr, hww₀⟩ := hGx.directed hrG hw₀G
          have hwd := hw₀_dec.imp
            (fun h ↦ hDec.pos_down t w₀ w h ((hGx.subset _ hwG).1) hww₀)
            (fun h ↦ hDec.neg_down t w₀ w h ((hGx.subset _ hwG).1) hww₀)
          exact ⟨w, hwG, ((hDec.compl t htf p (hG₀.subset hpG) hFp w ((hGx.subset _ hwG).1)
            ((hww₀.trans hw₀p).trans hr_p_le)).2.2 hwd).2
            (hDec.pos_down _ r w hrP ((hGx.subset _ hwG).1) hwr)⟩
        · obtain ⟨w, hwG, hwr, hwrp⟩ := hGx.directed hrG hr_pG
          exact fun hm ↦ (hcmp.mp hm) (ihp.mpr ⟨w, hwG, (hDec.compl t htf p (hG₀.subset hpG) hFp
            w ((hGx.subset _ hwG).1) (hwrp.trans hr_p_le)).2.1
            (hDec.neg_down t r w hrH ((hGx.subset _ hwG).1) hwr)⟩)
      · obtain ⟨p, hpG, _, hpp₀, hFp, r_p, hr_pG, hr_p_le⟩ := hlift_tag (hC_sub hc) hc
        obtain ⟨w_t, hw_tG, hw_th, hw_tp⟩ := hGx.directed hr_hitG hr_pG
        have hw_t_dec : ZFSet.pair t w_t ∈ Hpos ∨ ZFSet.pair t w_t ∈ Hneg :=
          hhit.elim
            (fun h ↦ Or.inl (hDec.pos_down t r_hit w_t h ((hGx.subset _ hw_tG).1) hw_th))
            (fun h ↦ Or.inr (hDec.neg_down t r_hit w_t h ((hGx.subset _ hw_tG).1) hw_th))
        have hch_dec : ∀ k ∈ ZFSet.omega.{u}, ∃ r ∈ G_x,
            ZFSet.pair (snocSeq t k) r ∈ Hpos ∨ ZFSet.pair (snocSeq t k) r ∈ Hneg := by
          intro k hk
          have hDN := hsep_hit (snocSeq t k) (snocSeq_mem_finSeqs htf hk) w_t
            ((hGx.subset _ hw_tG).2)
          have hDD : Pₙ.IsDense (ZFSet.sep (fun r ↦ ¬ Pₙ.Compat r w_t ∨
              ZFSet.pair (snocSeq t k) r ∈ Hpos ∨ ZFSet.pair (snocSeq t k) r ∈ Hneg) Pₙ.P) :=
            fun q hq ↦ by
              by_cases hc' : Pₙ.Compat q w_t
              · obtain ⟨z, hz, hzq, hzw⟩ := hc'
                obtain ⟨q', hq', hq'z, hmem⟩ := hDec.dense_union_child t htf w_t
                  ((hGx.subset _ hw_tG).1) hw_t_dec k hk p (hG₀.subset hpG) hpp₀
                  (hw_tp.trans hr_p_le) hFp z hz hzw
                exact ⟨q', ZFSet.mem_sep.mpr ⟨hq', Or.inr hmem⟩, hq'z.trans hzq⟩
              · exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, Or.inl hc'⟩, Pₙ.le_refl q hq⟩
          obtain ⟨r, hrG, hrD⟩ := hGx.meets_dense _ hDN hDD
          rcases (ZFSet.mem_sep.mp hrD).2 with hnc | hmem
          · obtain ⟨z, hzG, hzr, hzw⟩ := hGx.directed hrG hw_tG
            exact (hnc ⟨z, (hGx.subset _ hzG).1, hzr, hzw⟩).elim
          · exact ⟨r, hrG, hmem⟩
        have hun : x ∈ apply E t ↔ ∃ k ∈ ZFSet.omega.{u}, x ∈ apply E (snocSeq t k) := by
          rw [hEt, ZFSet.mem_sep]; exact ⟨And.right, fun h ↦ ⟨hx_W₀, h⟩⟩
        have hpos_iff : x ∈ apply E t ↔ ∃ r ∈ G_x, ZFSet.pair t r ∈ Hpos := by
          constructor
          · intro hm
            obtain ⟨k, hk, hmk⟩ := hun.mp hm
            obtain ⟨hdk, hrk⟩ := hch k hk
            obtain ⟨r, hrG, hrH⟩ := (ih _ (hβ ▸ hrk) _ hdk rfl (hch_dec k hk)).1.mp hmk
            obtain ⟨w, hwG, hwr, hww_t⟩ := hGx.directed hrG hw_tG
            have hwd := hw_t_dec.imp
              (fun h ↦ hDec.pos_down t w_t w h ((hGx.subset _ hwG).1) hww_t)
              (fun h ↦ hDec.neg_down t w_t w h ((hGx.subset _ hwG).1) hww_t)
            exact ⟨w, hwG, (hDec.union t htf p (hG₀.subset hpG) hFp w ((hGx.subset _ hwG).1)
              ((hww_t.trans hw_tp).trans hr_p_le)).2.1 hwd
              ⟨k, hk, hDec.pos_down _ r w hrH ((hGx.subset _ hwG).1) hwr⟩⟩
          · rintro ⟨r, hrG, hrH⟩
            obtain ⟨w₀, hw₀G, hw₀r, hw₀p⟩ := hGx.directed hrG hr_pG
            have hw₀H := hDec.pos_down t r w₀ hrH ((hGx.subset _ hw₀G).1) hw₀r
            have hDwN := hsep_wit t htf w₀ ((hGx.subset _ hw₀G).2)
            have hDwD : Pₙ.IsDense (ZFSet.sep (fun q ↦ ¬ Pₙ.Compat q w₀ ∨
                ∃ k ∈ ZFSet.omega.{u}, ZFSet.pair (snocSeq t k) q ∈ Hpos) Pₙ.P) := fun q hq ↦ by
              by_cases hc' : Pₙ.Compat q w₀
              · obtain ⟨z, hz, hzq, hzw₀⟩ := hc'
                obtain ⟨q', hq', hq'z, k, hk, hkq'⟩ :=
                  (hDec.union t htf p (hG₀.subset hpG) hFp w₀ ((hGx.subset _ hw₀G).1)
                    (hw₀p.trans hr_p_le)).1 hw₀H z hz hzw₀
                exact ⟨q', ZFSet.mem_sep.mpr ⟨hq', Or.inr ⟨k, hk, hkq'⟩⟩, hq'z.trans hzq⟩
              · exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, Or.inl hc'⟩, Pₙ.le_refl q hq⟩
            obtain ⟨q', hq'G, hq'D⟩ := hGx.meets_dense _ hDwN hDwD
            rcases (ZFSet.mem_sep.mp hq'D).2 with hnc | ⟨k, hk, hkq'⟩
            · obtain ⟨z, hzG, hzq', hzw₀⟩ := hGx.directed hq'G hw₀G
              exact (hnc ⟨z, (hGx.subset _ hzG).1, hzq', hzw₀⟩).elim
            · obtain ⟨hdk, hrk⟩ := hch k hk
              exact hun.mpr ⟨k, hk,
                (ih _ (hβ ▸ hrk) _ hdk rfl (hch_dec k hk)).1.mpr ⟨q', hq'G, hkq'⟩⟩
        refine ⟨hpos_iff, ⟨fun hnm ↦ ?_, fun ⟨r, hrG, hrH⟩ hm ↦ ?_⟩⟩
        · rcases hhit with hp_h | hn_h
          · exact (hnm (hpos_iff.mpr ⟨r_hit, hr_hitG, hp_h⟩)).elim
          · exact ⟨r_hit, hr_hitG, hn_h⟩
        · obtain ⟨r', hr'G, hr'H⟩ := hpos_iff.mp hm
          obtain ⟨w, hwG, hwr, hwr'⟩ := hGx.directed hrG hr'G
          exact hDec.disj _ (hDec.pos_down t r' w hr'H ((hGx.subset _ hwG).1) hwr')
            (hDec.neg_down t r w hrH ((hGx.subset _ hwG).1) hwr)
  exact fun t ht hdec ↦ hmain (apply rk t) t ht rfl hdec

/-! ### 5. `niceOfCodeName_mem_N`, `exists_codeDec_in_N`, and `readMatches_of_tower` -/

/-- `N ≺ H(θ)^M` is closed under Cartesian products. -/
private theorem elemSubmodel_prod_mem_rm {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ N a b : ZFSet.{u}} (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (hωθ : ZFSet.omega.{u} ∈ θ) (hEl : IsElemSubmodel (heredCardLtIn M θ) N)
    (ha : a ∈ N) (hb : b ∈ N) :
    ZFSet.prod a b ∈ N := by
  have hH := heredCardLtIn_isTransitive hθM hθReg.1
  have ham := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 ha)).1
  have hbm := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hb)).1
  have hpH := prod_mem_heredCardLtIn hθM hθReg hωθ (hEl.1 ha) (hEl.1 hb)
  have hfc : HThetaFormula M θ (fun ρ ↦
      ∃ x ∈ ρ 2, ∃ y ∈ ρ 3, ρ 0 = ZFSet.pair x y) := by htheta_auto
  obtain ⟨φ, hφ⟩ := hfc
  let ψ : ZFFormula := .all (.iff (.mem 0 1) φ)
  have huniq : ∀ p ∈ heredCardLtIn M θ,
      Realize { z | z ∈ heredCardLtIn M θ } ψ (envCons p (envCons a (fun _ ↦ b))) ↔
        p = ZFSet.prod a b := by
    intro p hpH'
    simp only [ψ, realize_all, realize_iff, realize_mem, envCons_zero, envCons_succ]
    have hiff : ∀ z ∈ heredCardLtIn M θ,
        Realize { w | w ∈ heredCardLtIn M θ } φ
          (envCons z (envCons p (envCons a (fun _ ↦ b)))) ↔ z ∈ ZFSet.prod a b := fun z hz ↦ by
      have := hφ (envCons z (envCons p (envCons a (fun _ ↦ b)))) fun i ↦ by
        rcases i with _ | _ | _ | _
        · exact hz
        · exact hpH'
        · exact hEl.1 ha
        · exact hEl.1 hb
      simpa only [envCons_zero, envCons_succ, ZFSet.mem_prod] using this
    constructor
    · intro hall; refine ZFSet.ext fun z ↦ ?_
      by_cases hz : z ∈ heredCardLtIn M θ
      · exact (hall z hz).trans (hiff z hz)
      · exact ⟨fun h ↦ (hz (hH _ hpH' h)).elim, fun h ↦ (hz (hH _ hpH h)).elim⟩
    · rintro rfl z hz; exact (hiff z hz).symm
  obtain ⟨p, hpN, hpR⟩ := elemSubmodel_witness hEl (φ := ψ)
    (ρ := envCons a (fun _ ↦ b)) (fun i ↦ by rcases i with _ | _ <;> assumption)
    ⟨_, hpH, (huniq _ hpH).mpr rfl⟩
  have _ := prod_mem ham hbm
  rwa [(huniq p (hEl.1 hpN)).mp hpR] at hpN

/-- `codeBase (zfNat n) ∈ N` when `ω ∈ N`. -/
theorem codeBase_mem_N {M : CTM.{u}} {θ N : ZFSet.{u}}
    (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (hωθ : ZFSet.omega.{u} ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn M.carrier θ) N)
    (hωN : ZFSet.omega.{u} ∈ N) (n : ℕ) :
    codeBase (zfNat n) ∈ N := by
  have hH := heredCardLtIn_isTransitive hθM hθReg.1
  have hnw : zfNat.{u} n ∈ ZFSet.omega.{u} := zfNat_mem_omega n
  have hnv : zfNat.{u} n ∈ M.carrier := TransitiveModel.trans omega_mem hnw
  have h0N := elemSubmodel_countable_subset hθM hθReg hωθ hEl hωN isCountableIn_omega
    (zfNat_mem_omega 0)
  have h1N := elemSubmodel_countable_subset hθM hθReg hωθ hEl hωN isCountableIn_omega
    (zfNat_mem_omega 1)
  have h2N := elemSubmodel_countable_subset hθM hθReg hωθ hEl hωN isCountableIn_omega
    (zfNat_mem_omega 2)
  have hznN := elemSubmodel_countable_subset hθM hθReg hωθ hEl hωN isCountableIn_omega hnw
  have hfs_m : finSeqs ZFSet.omega.{u} ∈ M.carrier := finSeqs_mem_of_mem omega_mem
  have hfs_H : finSeqs ZFSet.omega.{u} ∈ heredCardLtIn M.carrier θ :=
    finSeqs_mem_heredCardLtIn hθM hθReg hωθ (omega_mem_heredCardLtIn hθM hθReg.1 hωθ)
  have hfsN : finSeqs ZFSet.omega.{u} ∈ N := by
    have hfc : HThetaFormula M.carrier θ (fun ρ ↦
        ∃ m ∈ ρ 2, ZFSet.IsFunc m (ρ 2) (ρ 0)) := by htheta_auto
    obtain ⟨φ, hφ⟩ := hfc
    let ψ : ZFFormula := .all (.iff (.mem 0 1) φ)
    have huniq : ∀ F ∈ heredCardLtIn M.carrier θ,
        Realize { z | z ∈ heredCardLtIn M.carrier θ } ψ (envCons F (fun _ ↦ ZFSet.omega.{u})) ↔
          F = finSeqs ZFSet.omega.{u} := by
      intro F hFH
      simp only [ψ, realize_all, realize_iff, realize_mem, envCons_zero, envCons_succ]
      have hiff : ∀ z ∈ heredCardLtIn M.carrier θ,
          Realize { w | w ∈ heredCardLtIn M.carrier θ } φ
            (envCons z (envCons F (fun _ ↦ ZFSet.omega.{u}))) ↔
            z ∈ finSeqs ZFSet.omega.{u} := fun z hz ↦ by
        have := hφ (envCons z (envCons F (fun _ ↦ ZFSet.omega.{u}))) fun i ↦ by
          rcases i with _ | _ | _ <;> [exact hz; exact hFH; exact hEl.1 hωN]
        simpa only [envCons_zero, envCons_succ, mem_finSeqs] using this
      constructor
      · intro hall; refine ZFSet.ext fun z ↦ ?_
        by_cases hz : z ∈ heredCardLtIn M.carrier θ
        · exact (hall z hz).trans (hiff z hz)
        · exact ⟨fun h ↦ (hz (hH _ hFH h)).elim, fun h ↦ (hz (hH _ hfs_H h)).elim⟩
      · rintro rfl z hz; exact (hiff z hz).symm
    obtain ⟨F, hFN, hFR⟩ := elemSubmodel_witness hEl (φ := ψ) (fun _ ↦ hωN)
      ⟨_, hfs_H, (huniq _ hfs_H).mpr rfl⟩
    have _ := hfs_m
    rwa [(huniq F (hEl.1 hFN)).mp hFR] at hFN
  have hP3N := elemSubmodel_prod_mem_rm hθM hθReg hωθ hEl hωN
    (elemSubmodel_prod_mem_rm hθM hθReg hωθ hEl hznN
      (elemSubmodel_prod_mem_rm hθM hθReg hωθ hEl hωN hωN))
  have hcyl_N : ZFSet.sep (fun z ↦ ∃ i ∈ zfNat.{u} n, ∃ j ∈ ZFSet.omega.{u},
      ∃ k ∈ ZFSet.omega.{u}, z = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j k)))
      (ZFSet.prod ZFSet.omega.{u}
        (ZFSet.prod (zfNat n) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}))) ∈ N := by
    have _ : zfNat.{u} 2 ∈ M.carrier := TransitiveModel.trans omega_mem (zfNat_mem_omega 2)
    have _ := hnv
    exact elem_sep_mem_of_HTheta_def hθM hθReg hωθ hEl hP3N
      (by htheta_auto : HThetaFormula M.carrier θ (fun ρ ↦
        ∃ i ∈ ρ 1, ∃ j ∈ ρ 2, ∃ k ∈ ρ 2,
          ρ 0 = ZFSet.pair (ρ 3) (ZFSet.pair i (ZFSet.pair j k))))
      (by zfdef) [zfNat n, ZFSet.omega.{u}, zfNat 2] (by simp [hznN, hωN, h2N])
      fun _ _ ↦ by simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]
  have hlblN := elemSubmodel_union_mem hθM hθReg hωθ hEl
    (elemSubmodel_upair_mem hθM hθReg hωθ hEl h0N h1N) hcyl_N
  exact elemSubmodel_prod_mem_rm hθM hθReg hωθ hEl hfsN hlblN

/-- `HThetaFormula` for `ForcesInNice` (purely bounded `Δ₀`!). -/
private theorem htheta_forcesInNice {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ : ZFSet.{u}} (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ) :
    HThetaFormula M θ (fun ρ ↦
      ρ 2 ∈ ρ 0 ∧ ∀ q ∈ ρ 0, ZFSet.pair q (ρ 2) ∈ ρ 1 →
        ∃ q' ∈ ρ 0, ZFSet.pair q' q ∈ ρ 1 ∧
          ∃ w ∈ ρ 0, ZFSet.pair q' w ∈ ρ 1 ∧ ZFSet.pair (ρ 3) w ∈ ρ 4) := by
  have hle : HThetaFormula M θ (fun ρ ↦ ZFSet.pair (ρ 0) (ρ 1) ∈ ρ 2) := by htheta_auto
  exact (HThetaFormula.memVar 2 0).and
    (HThetaFormula.ball hθM hθReg.1 0
      ((hle.reindex fun | 0 => 0 | 1 => 3 | _ => 2).imp
        (HThetaFormula.bex hθM hθReg.1 1
          ((hle.reindex fun | 0 => 0 | 1 => 1 | _ => 3).and
            (HThetaFormula.bex hθM hθReg.1 2
              ((hle.reindex fun | 0 => 1 | 1 => 0 | _ => 4).and
                (hle.reindex fun | 0 => 6 | 1 => 0 | _ => 7)))))))

/-- `niceOfCodeName P₀ n C_name ∈ N` when `C_name, P₀.P, P₀.le, P₀.one, codeBase (zfNat n) ∈ N`. -/
theorem niceOfCodeName_mem_N {P₀ : ForcingPoset s.middle.carrier}
    {N θ : ZFSet.{u}}
    (hθM : θ ∈ s.middle.carrier) (hθReg : IsRegularCardinalIn s.middle.carrier θ)
    (hωθ : ZFSet.omega.{u} ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn s.middle.carrier θ) N)
    (hP₀N : P₀.P ∈ N) (hL₀N : P₀.le ∈ N) (h1₀N : P₀.one ∈ N)
    {n : ℕ} (hcbN : codeBase (zfNat n) ∈ N)
    {C_name : ZFSet.{u}} (hCN : C_name ∈ N) :
    niceOfCodeName P₀ n C_name ∈ N := by
  have hprodN : ZFSet.prod (codeBase (zfNat n)) P₀.P ∈ N :=
    elemSubmodel_prod_mem_rm hθM hθReg hωθ hEl hcbN hP₀N
  have hdef_fm : Definable3 s.middle.carrier fun w t b ↦ ForcesMem P₀ w (check P₀.one t) b := by
    have h1 := definable3_forcesMem_tool P₀
    have h2 : DefTerm s.middle.carrier fun ρ ↦ check P₀.one (ρ (1 + 1)) :=
      defTerm_check P₀.one_mem (DefTerm.var (1 + 1))
    have h3 : Definable3 s.middle.carrier fun w t b ↦
        ∃ c ∈ s.middle.carrier, c = check P₀.one t ∧ ForcesMem P₀ w c b :=
      DefinablePred.of_iff (by zfdef [h1, h2]) fun _ _ ↦ Iff.rfl
    exact h3.of_iff fun _ hρ ↦
      ⟨fun ⟨_, _, hc, hf⟩ ↦ by dsimp only; rwa [← hc],
       fun hf ↦ ⟨_, check_mem P₀.one_mem (hρ 1), rfl, hf⟩⟩
  have hdef : Definable1 s.middle.carrier fun z ↦
      ∃ t ∈ codeBase (zfNat n), ∃ w ∈ P₀.P,
        z = ZFSet.pair t w ∧ ForcesMem P₀ w (check P₀.one t) C_name := by
    have _ : codeBase (zfNat n) ∈ s.middle.carrier :=
      ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hcbN)).1
    have _ := P₀.P_mem
    have _ : C_name ∈ s.middle.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hCN)).1
    zfdef [hdef_fm]
  have hht_fm : HThetaFormula s.middle.carrier θ (fun ρ ↦
      ForcesMemRel s.middle.carrier (ρ 0) (ρ 1) (ρ 2) (check (ρ 3) (ρ 4)) (ρ 5)) :=
    HThetaFormula.of_forcesMem hθM hθReg hωθ
      (HThetaTerm.var 0) (HThetaTerm.var 1) (HThetaTerm.var 2)
      (HThetaTerm.check hθM hθReg hωθ (HThetaTerm.var 3) (HThetaTerm.var 4))
      (HThetaTerm.var 5)
  have hpair_eq : HThetaFormula s.middle.carrier θ (fun ρ ↦ ρ 0 = ZFSet.pair (ρ 1) (ρ 2)) := by
    htheta_auto
  have hht : HThetaFormula s.middle.carrier θ (fun ρ ↦
      ∃ t ∈ ρ 1, ∃ w ∈ ρ 2, ρ 0 = ZFSet.pair t w ∧
        ForcesMemRel s.middle.carrier (ρ 2) (ρ 3) w (check (ρ 4) t) (ρ 5)) :=
    HThetaFormula.bex hθM hθReg.1 1
      (HThetaFormula.bex hθM hθReg.1 3
        ((hpair_eq.reindex fun | 0 => 2 | 1 => 1 | _ => 0).and
          (hht_fm.reindex fun | 0 => 4 | 1 => 5 | 2 => 0 | 3 => 6 | 4 => 1 | _ => 7)))
  exact elem_sep_mem_of_HTheta_def hθM hθReg hωθ hEl hprodN hht hdef
    [codeBase (zfNat n), P₀.P, P₀.le, P₀.one, C_name]
    (by simp [hcbN, hP₀N, hL₀N, h1₀N, hCN])
    fun z _ ↦ by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ, forcesMemRel_iff P₀]

/-- `readMatches_any_code`: for any `C_name ∈ N` and `p₀ ∈ G₀` forcing `HasEval`
and `q ∈ Ġₙ ↔ evalCodeOn n C_name żₙ`, `q ∈ G_x ↔ evalCodeOn W₀ n (val G₀ C_name) x`. -/
theorem readMatches_any_code
    {S : RemapStageData s c P_tag δ}
    {params : ZFSet.{u}} {gm : GoodCutModel s θ} (mp : ModelParams S params gm)
    (h1_0N : (S.iters 0).poset.one ∈ gm.middleSubmodel)
    (h0N : (∅ : ZFSet.{u}) ∈ gm.middleSubmodel)
    {n : ℕ} {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric (S.iters 0).poset G₀)
    {x : ZFSet.{u}} (hx : x ∈ tuples s.middle.carrier c.X (zfNat n))
    {G_x : Set ZFSet.{u}} (hGx : IsElemGeneric (S.iters n).poset gm.middleSubmodel G_x)
    (hBase : MatchesBase S n gm.middleSubmodel x G_x)
    {emb : CompleteEmbedding (S.iters 0).poset (S.iters n).poset}
    (hExt : ∀ p ∈ (S.iters 0).poset.P, p ∈ gm.middleSubmodel →
      (p ∈ G₀ ↔ ∃ r ∈ G_x, (S.iters n).poset.Le r (apply emb.fn p)))
    {q C_name p₀ Hpos Hneg A E α rk : ZFSet.{u}}
    (hCN : C_name ∈ gm.middleSubmodel) (hCName : IsName (S.iters 0).poset.P C_name)
    (hp₀G : p₀ ∈ G₀)
    (hqP : q ∈ (S.iters n).poset.P) (hqN : q ∈ gm.middleSubmodel)
    (hDec : CodeDecRel s c δ emb n
      (niceOfCodeName (S.iters 0).poset n C_name) p₀ Hpos Hneg)
    (hEval : IsCodeEval (s.middle.extend (S.iters 0).poset hG₀).carrier
      (cantorRealsIn (s.middle.extend (S.iters 0).poset hG₀).carrier)
      (zfNat n) (val G₀ C_name) E α rk)
    (hdom0 : ∅ ∈ dom E) (hEA : apply E ∅ = A)
    (hC_sub : val G₀ C_name ⊆ codeBase (zfNat n))
    (hmem_tag_N : ∀ u ∈ val G₀ C_name, u ∈ gm.middleSubmodel)
    (hsep_D₀ : ∀ u ∈ gm.middleSubmodel,
      ZFSet.sep (fun q' ↦ (S.iters 0).poset.Le q' p₀ ∧
        (ForcesInNice (S.iters 0).poset (niceOfCodeName (S.iters 0).poset n C_name) q' u ∨
         ∀ q'' ∈ (S.iters 0).poset.P, (S.iters 0).poset.Le q'' q' →
           ¬ ForcesInNice (S.iters 0).poset (niceOfCodeName (S.iters 0).poset n C_name) q'' u) ∨
        ¬ (S.iters 0).poset.Compat q' p₀) (S.iters 0).poset.P ∈ gm.middleSubmodel)
    (hsep_hit : ∀ t ∈ finSeqs ZFSet.omega.{u}, ∀ ep ∈ gm.middleSubmodel,
      ZFSet.sep (fun r ↦ ¬ (S.iters n).poset.Compat r ep ∨
        ZFSet.pair t r ∈ Hpos ∨ ZFSet.pair t r ∈ Hneg) (S.iters n).poset.P ∈ gm.middleSubmodel)
    (hsep_wit : ∀ t ∈ finSeqs ZFSet.omega.{u}, ∀ w₀ ∈ gm.middleSubmodel,
      ZFSet.sep (fun q' ↦ ¬ (S.iters n).poset.Compat q' w₀ ∨
        ∃ k ∈ ZFSet.omega.{u}, ZFSet.pair (snocSeq t k) q' ∈ Hpos) (S.iters n).poset.P ∈
        gm.middleSubmodel)
    (hsep_q : ZFSet.sep (fun p ↦ ¬ (S.iters 0).poset.Compat p p₀ ∨
      ((S.iters 0).poset.Le p p₀ ∧
        ∀ r ∈ (S.iters n).poset.P, (S.iters n).poset.Le r (apply emb.fn p) →
          ((S.iters n).poset.Le r q → ZFSet.pair ∅ r ∉ Hneg) ∧
          (¬ (S.iters n).poset.Compat r q → ZFSet.pair ∅ r ∉ Hpos))) (S.iters 0).poset.P ∈
      gm.middleSubmodel)
    (hsep_decq : ZFSet.sep (fun r ↦ (S.iters n).poset.Le r q ∨
      ¬ (S.iters n).poset.Compat r q) (S.iters n).poset.P ∈ gm.middleSubmodel)
    (hemb_appN : ∀ p ∈ (S.iters 0).poset.P, p ∈ gm.middleSubmodel →
      apply emb.fn p ∈ gm.middleSubmodel)
    (hagree_pos : ∀ r ∈ (S.iters n).poset.P, (S.iters n).poset.Le r (apply emb.fn p₀) →
      (S.iters n).poset.Le r q → ZFSet.pair ∅ r ∉ Hneg)
    (hagree_neg : ∀ r ∈ (S.iters n).poset.P, (S.iters n).poset.Le r (apply emb.fn p₀) →
      ¬ (S.iters n).poset.Compat r q → ZFSet.pair ∅ r ∉ Hpos) :
    q ∈ G_x ↔ x ∈ A := by
  let P₀ := (S.iters 0).poset
  let Pₙ := (S.iters n).poset
  let N := gm.middleSubmodel
  have hθM := s.ground_sub gm.theta_mem
  have hθReg := mp.theta_reg_M
  have h1θ := mp.aleph1_lt_theta
  have hEl := mp.elem.2.2
  have hG₀N := elem_generic_inter hθM hθReg h1θ hEl (S.cccs 0)
    (mp.iterP_mem 0) (mp.iterLe_mem 0) h1_0N hG₀
  have hDq_dense : P₀.IsDense (ZFSet.sep (fun p ↦ ¬ P₀.Compat p p₀ ∨
      (P₀.Le p p₀ ∧ ∀ r ∈ Pₙ.P, Pₙ.Le r (apply emb.fn p) →
        (Pₙ.Le r q → ZFSet.pair ∅ r ∉ Hneg) ∧
        (¬ Pₙ.Compat r q → ZFSet.pair ∅ r ∉ Hpos))) P₀.P) := fun p hp ↦ by
    by_cases hc : P₀.Compat p p₀
    · obtain ⟨w, hw, hwp, hwp₀⟩ := hc
      refine ⟨w, ZFSet.mem_sep.mpr ⟨hw, Or.inr ⟨hwp₀, fun r hr hrew ↦ ?_⟩⟩, hwp⟩
      have hrep₀ : Pₙ.Le r (apply emb.fn p₀) :=
        hrew.trans (emb.mono _ hw _ (hG₀.subset hp₀G) hwp₀)
      exact ⟨hagree_pos r hr hrep₀, hagree_neg r hr hrep₀⟩
    · exact ⟨p, ZFSet.mem_sep.mpr ⟨hp, Or.inl hc⟩, P₀.le_refl p hp⟩
  obtain ⟨p, hpGN, hpD⟩ := hG₀N.meets_dense _ hsep_q hDq_dense
  obtain ⟨hpp₀, hroot_ok⟩ : P₀.Le p p₀ ∧ ∀ r ∈ Pₙ.P, Pₙ.Le r (apply emb.fn p) →
      (Pₙ.Le r q → ZFSet.pair ∅ r ∉ Hneg) ∧
      (¬ Pₙ.Compat r q → ZFSet.pair ∅ r ∉ Hpos) := by
    rcases (ZFSet.mem_sep.mp hpD).2 with hnc | hok
    · exact (hnc (hG₀.compat hpGN.1 hp₀G)).elim
    · exact hok
  obtain ⟨r_p, hr_pG, hr_p_le⟩ := (hExt p (hG₀.subset hpGN.1) hpGN.2).mp hpGN.1
  have hdec0 : ∃ r ∈ G_x, ZFSet.pair ∅ r ∈ Hpos ∨ ZFSet.pair ∅ r ∈ Hneg := by
    have hDN := hsep_hit ∅ empty_mem_finSeqs_omega (apply emb.fn p)
      (hemb_appN p (hG₀.subset hpGN.1) hpGN.2)
    have hDD : Pₙ.IsDense (ZFSet.sep (fun r ↦ ¬ Pₙ.Compat r (apply emb.fn p) ∨
        ZFSet.pair ∅ r ∈ Hpos ∨ ZFSet.pair ∅ r ∈ Hneg) Pₙ.P) := fun r hr ↦ by
      by_cases hc : Pₙ.Compat r (apply emb.fn p)
      · obtain ⟨w, hw, hwr, hwep⟩ := hc
        obtain ⟨r', hr', hr'w, hmem⟩ :=
          hDec.dense_root w hw
            (hwep.trans (emb.mono _ (hG₀.subset hpGN.1) _ (hG₀.subset hp₀G) hpp₀))
        exact ⟨r', ZFSet.mem_sep.mpr ⟨hr', Or.inr hmem⟩, hr'w.trans hwr⟩
      · exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, Or.inl hc⟩, Pₙ.le_refl r hr⟩
    obtain ⟨r, hrG, hrD⟩ := hGx.meets_dense _ hDN hDD
    rcases (ZFSet.mem_sep.mp hrD).2 with hnc | hmem
    · obtain ⟨w, hwG, hwr, hwrp⟩ := hGx.directed hrG hr_pG
      exact (hnc ⟨w, (hGx.subset _ hwG).1, hwr, hwrp.trans hr_p_le⟩).elim
    · exact ⟨r, hrG, hmem⟩
  obtain ⟨hpos_iff, hneg_iff⟩ :=
    codeDec_sound_and_elem_iff mp h1_0N h0N hG₀ hx hGx hBase hExt hCN hCName hp₀G hDec hEval
      hC_sub hmem_tag_N hsep_D₀ hsep_hit hsep_wit ∅ hdom0 hdec0
  rw [hEA] at hpos_iff hneg_iff
  constructor
  · intro hqG
    by_contra hnx
    obtain ⟨r, hrG, hrN⟩ := hneg_iff.mp hnx
    obtain ⟨w, hwG, hwr, hwq⟩ := hGx.directed hrG hqG
    obtain ⟨z, hzG, hzw, hzp⟩ := hGx.directed hwG hr_pG
    exact (hroot_ok z (hGx.subset _ hzG).1 (hzp.trans hr_p_le)).1 (hzw.trans hwq)
      (hDec.neg_down ∅ r z hrN (hGx.subset _ hzG).1 (hzw.trans hwr))
  · intro hxA
    have hDD : Pₙ.IsDense (ZFSet.sep (fun r ↦ Pₙ.Le r q ∨ ¬ Pₙ.Compat r q) Pₙ.P) := fun r hr ↦ by
      by_cases hc : Pₙ.Compat r q
      · obtain ⟨w, hw, hwr, hwq⟩ := hc
        exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, Or.inl hwq⟩, hwr⟩
      · exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, Or.inr hc⟩, Pₙ.le_refl r hr⟩
    obtain ⟨r, hrG, hrD⟩ := hGx.meets_dense _ hsep_decq hDD
    rcases (ZFSet.mem_sep.mp hrD).2 with hrq | hinc
    · exact hGx.upward hrG hqP hqN hrq
    · exfalso
      obtain ⟨r', hr'G, hr'P⟩ := hpos_iff.mp hxA
      obtain ⟨w, hwG, hwr, hwr'⟩ := hGx.directed hrG hr'G
      obtain ⟨z, hzG, hzw, hzp⟩ := hGx.directed hwG hr_pG
      exact (hroot_ok z (hGx.subset _ hzG).1 (hzp.trans hr_p_le)).2
        (fun ⟨v, hv, hvz, hvq⟩ ↦ hinc ⟨v, hv, hvz.trans (hzw.trans hwr), hvq⟩)
        (hDec.pos_down ∅ r' z hr'P (hGx.subset _ hzG).1 (hzw.trans hwr'))

end TopologyByExample.Forcing.CaptureWideModels
