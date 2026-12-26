/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Mathias.Basic
public import TopologyByExample.Forcing.TrivialInPowerRows.Escape
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.HitSystems.MathiasFusion
import TopologyByExample.Forcing.Mathias.Decide
import TopologyByExample.Forcing.Mathias.Pieces
import TopologyByExample.Forcing.Mathias.Real
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.ProperModels.TraceReflect
import TopologyByExample.Forcing.TreePoset.Promise

/-!
# Mathias forcing keeps escapes

Let the rows of a relation on the natural numbers have at most two members. By pure decision, every
condition has a pure extension which forces a member of a given row into a given named set, if
this set is forced to meet the row. So for a condition in a countable elementary submodel the set of
the numbers which some pure extension forces into the named set meets all rows. It belongs to the
submodel, and hence it contains a member of each set `H` which meets all such sets of the submodel.
A fusion with infinite sets from the submodel treats all names in the submodel at once, and it also
makes the condition generic. So Mathias forcing preserves the rows given by two injections with
disjoint ranges.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.TrivialInPowerRows

open TransitiveModel PPointLimit RowHitting Mathias ProperPreservation
open LaverHitting (choices column)

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {A B D E G G₁ G₂ H K W X Y Z e θ a c i j p q r s t : ZFSet.{u}}

/-- The conditions which `G` pairs with `i` are predense below `q`. -/
private def Low (V : Set ZFSet.{u}) [TransitiveModel V] (G i q : ZFSet.{u}) : Prop :=
  ∀ r ∈ (mathiasPoset V).P, ZFSet.pair r q ∈ (mathiasPoset V).le → ∃ a ∈ (mathiasPoset V).P,
    ZFSet.pair a i ∈ G ∧ ∃ w ∈ (mathiasPoset V).P,
      ZFSet.pair w r ∈ (mathiasPoset V).le ∧ ZFSet.pair w a ∈ (mathiasPoset V).le

private theorem low_iff : Low V G i q ↔
    IsPredenseBelow (mathiasPoset V) (column (mathiasPoset V) G i) q := by
  constructor
  · intro h r hr
    obtain ⟨a, ha, hai, w, hw, h1, h2⟩ := h r hr.mem_left hr
    exact ⟨a, ZFSet.mem_sep.mpr ⟨ha, hai⟩, w, hw, h1, h2⟩
  · intro h r _ hr
    obtain ⟨a, ha, w, hw, h1, h2⟩ := h r hr
    exact ⟨a, (ZFSet.mem_sep.mp ha).1, (ZFSet.mem_sep.mp ha).2, w, hw, h1, h2⟩

private theorem Low.mono (h : Low V G i q) (hr : (mathiasPoset V).Le r q) : Low V G i r :=
  fun w hw hwr ↦ h w hw (ForcingPoset.Le.trans (poset := mathiasPoset V) hwr hr)

private theorem definable_low : Definable3 V (Low V) := by
  have hP := (mathiasPoset V).P_mem
  have hL := (mathiasPoset V).le_mem
  unfold Low
  zfdef

private theorem definable_isCode : Definable3 V fun q t X ↦ q = code t X :=
  definable_eq_code 0 1 2

private theorem code_mem_pow (ht : t ∈ V) (hX : X ∈ V) :
    code t X ∈ powersetIn V (finSeqs ZFSet.omega.{u}) :=
  (mem_powersetIn (finSeqs_mem_of_mem omega_mem)).mpr ⟨code_mem ht hX, ZFSet.sep_subset⟩

private theorem mem_nat_parts : X ∈ parts V ZFSet.omega ↔ X ∈ V ∧ IsInfiniteSubOmega X :=
  (mem_parts omega_mem).trans ⟨fun h ↦ ⟨h.1, h.2.2⟩, fun h ↦ ⟨h.1, h.2.1, h.2⟩⟩

private theorem cond_parts (h : Cond V s X) : X ∈ parts V ZFSet.omega :=
  mem_nat_parts.mpr ⟨h.mem, h.inf⟩

private theorem cond_shrink (h : Cond V s X) (hY : Y ∈ parts V ZFSet.omega) (hYX : Y ⊆ X) :
    Cond V s Y :=
  h.shrink (mem_nat_parts.mp hY).1 (mem_nat_parts.mp hY).2 hYX

/-- **Fusion over a submodel.** Suppose that each condition with infinite part in the submodel has a
pure extension there with the sections of `G₁` and `G₂` at a given element of the submodel predense
below it. Then one pure extension works for all elements of the submodel. -/
private theorem exists_fused (hK : Model V θ K) (hI : parts V ZFSet.omega ∈ K)
    (hG₁ : G₁ ∈ V) (hG₂ : G₂ ∈ V) (hX : Cond V s X) (hXK : X ∈ K)
    (h₁ : ∀ D ∈ K, ∀ t, ∀ Y ∈ K, Cond V t Y → ∃ Z ∈ K, Z ⊆ Y ∧ Cond V t Z ∧
      Low V G₁ D (code t Z))
    (h₂ : ∀ D ∈ K, ∀ t, ∀ Y ∈ K, Cond V t Y → ∃ Z ∈ K, Z ⊆ Y ∧ Cond V t Z ∧
      Low V G₂ D (code t Z)) :
    ∃ B ⊆ X, Cond V s B ∧ ∀ D ∈ K, Low V G₁ D (code s B) ∧ Low V G₂ D (code s B) := by
  have hKV : K ∈ V := hK.elem.1
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have hF : finSeqs ZFSet.omega.{u} ∈ V := finSeqs_mem_of_mem hw
  have hPF := powersetIn_mem hF
  have hlo := definable_low (V := V)
  have hco := definable_isCode (V := V)
  have hws := hK.countable_subset (hK.omega_mem hI) isCountableIn_omega
  obtain ⟨g, hg, hgi⟩ := hK.elem.2.1
  let S := ZFSet.sep (· ∈ K) (parts V X)
  have hSm {Y : ZFSet.{u}} : Y ∈ S ↔ Y ∈ parts V ZFSet.omega ∧ Y ⊆ X ∧ Y ∈ K := by
    rw [ZFSet.mem_sep, mem_parts hX.mem, mem_nat_parts]
    tauto
  let R (t Y : ZFSet.{u}) : Prop := ∀ j ∈ ZFSet.omega.{u}, (∃ v ∈ ZFSet.omega.{u},
    ZFSet.pair j v ∈ t) → ∀ D ∈ K, ZFSet.pair D j ∈ g →
      ∃ q ∈ powersetIn V (finSeqs ZFSet.omega.{u}), q = code t Y ∧ Low V G₁ D q ∧ Low V G₂ D q
  have hdom {t j : ZFSet.{u}} (ht : t ∈ finSeqs ZFSet.omega.{u}) :
      (∃ v ∈ ZFSet.omega.{u}, ZFSet.pair j v ∈ t) ↔ j ∈ dom t := by
    refine ⟨fun ⟨v, _, h⟩ ↦ mem_dom.mpr ⟨v, h⟩, fun h ↦ ?_⟩
    obtain ⟨v, h⟩ := mem_dom.mp h
    exact ⟨v, (ZFSet.pair_mem_prod.mp ((finSeqs_isFunc_dom ht).1 h)).2, h⟩
  have hRi {t Y : ZFSet.{u}} (hY : Cond V t Y) : R t Y ↔ ∀ j : ℕ, zfNat j ∈ dom t →
      ∀ D ∈ K, ZFSet.pair D (zfNat j) ∈ g →
        Low V G₁ D (code t Y) ∧ Low V G₂ D (code t Y) := by
    constructor
    · intro h j hj D hD hDj
      obtain ⟨_, _, rfl, h⟩ := h _ (zfNat_mem_omega j) ((hdom hY.seq).mpr hj) D hD hDj
      exact h
    · intro h j hj hjt D hD hDj
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
      exact ⟨_, code_mem_pow (trans hF hY.seq) hY.mem, rfl, h j ((hdom hY.seq).mp hjt) D hD hDj⟩
  obtain ⟨B, hB, hBX, hBR⟩ := fusion_in (S := S) (R := R) hX
    (sep_mem_of_definable (by zfdef) (parts_mem hX.mem)) ZFSet.sep_subset
    (hSm.mpr ⟨cond_parts hX, fun _ h ↦ h, hXK⟩) (fun Y hY n hn ↦ by
      obtain ⟨hY, hYX, hYK⟩ := hSm.mp hY
      let Z := ZFSet.sep (fun k ↦ n ∈ k) Y
      have hZ : Z ∈ K := hK.sep hYK (PureDelta0.mem 1 0) [n] (by simp [hws hn]) fun _ _ ↦ Iff.rfl
      obtain ⟨W, -, hWi, hWY, hWn⟩ := exists_beyond (mem_nat_parts.mp hY).1
        (mem_nat_parts.mp hY).2 hn
      refine ⟨Z, hSm.mpr ⟨mem_nat_parts.mpr ⟨hK.trans hZ, fun k hk ↦
        (mem_nat_parts.mp hY).2.1 (ZFSet.sep_subset hk), fun i hi ↦ ?_⟩,
          fun k hk ↦ hYX (ZFSet.sep_subset hk), hZ⟩, ZFSet.sep_subset,
            fun k hk ↦ (ZFSet.mem_sep.mp hk).2⟩
      obtain ⟨k, hk, hik⟩ := hWi.2 i hi
      exact ⟨k, ZFSet.mem_sep.mpr ⟨hWY hk, hWn k hk⟩, hik⟩)
    (by unfold R; zfdef [hlo, hco])
    (fun t Y Z _ hY hZ _ hZY h ↦ (hRi hZ).mpr fun j hj D hD hDj ↦
      ((hRi hY).mp h j hj D hD hDj).imp (·.mono (hY.le_shrink hZ hZY))
        (·.mono (hY.le_shrink hZ hZY)))
    fun t Y hY _ hc ↦ by
      obtain ⟨l, htl⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega hc.seq)
      have key (i : ℕ) : ∃ Z ∈ S, Z ⊆ Y ∧ ∀ j < i, ∀ D ∈ K, ZFSet.pair D (zfNat j) ∈ g →
          Low V G₁ D (code t Z) ∧ Low V G₂ D (code t Z) := by
        induction i with
        | zero => exact ⟨Y, hY, fun _ h ↦ h, by simp⟩
        | succ i ih =>
          obtain ⟨Z, hZ, hZY, hZp⟩ := ih
          obtain ⟨hZi, hZX, hZK⟩ := hSm.mp hZ
          have hcZ := cond_shrink hc hZi hZY
          by_cases hex : ∃ D ∈ K, ZFSet.pair D (zfNat i) ∈ g
          · obtain ⟨D, hD, hDi⟩ := hex
            obtain ⟨Z₁, hZ₁K, hZ₁, hc₁, hl₁⟩ := h₁ D hD t Z hZK hcZ
            obtain ⟨Z₂, hZ₂K, hZ₂, hc₂, hl₂⟩ := h₂ D hD t Z₁ hZ₁K hc₁
            refine ⟨Z₂, hSm.mpr ⟨cond_parts hc₂, fun _ h ↦ hZX (hZ₁ (hZ₂ h)), hZ₂K⟩,
              fun _ h ↦ hZY (hZ₁ (hZ₂ h)), fun j hj D' hD' hDj ↦ ?_⟩
            rcases Nat.lt_succ_iff_lt_or_eq.mp hj with hj | rfl
            · have hle := hcZ.le_shrink hc₂ fun _ h ↦ hZ₁ (hZ₂ h)
              exact (hZp j hj D' hD' hDj).imp (·.mono hle) (·.mono hle)
            · obtain rfl := hgi.2 _ hD _ hD' _ (zfNat_mem_omega j) hDi hDj
              exact ⟨hl₁.mono (hc₁.le_shrink hc₂ hZ₂), hl₂⟩
          · refine ⟨Z, hZ, hZY, fun j hj D' hD' hDj ↦ ?_⟩
            rcases Nat.lt_succ_iff_lt_or_eq.mp hj with hj | rfl
            · exact hZp j hj D' hD' hDj
            · exact (hex ⟨D', hD', hDj⟩).elim
      obtain ⟨Z, hZ, hZY, hZp⟩ := key l
      exact ⟨Z, hZ, hZY, (hRi (cond_shrink hc (hSm.mp hZ).1 hZY)).mpr fun j hj ↦
        hZp j (zfNat_mem_iff.mp (htl ▸ hj))⟩
  refine ⟨B, hBX, hB, fun D hD ↦ ?_⟩
  obtain ⟨j, hj, hDj⟩ : ∃ j ∈ ZFSet.omega.{u}, ZFSet.pair D j ∈ g := by
    obtain ⟨j, h, -⟩ := hgi.1.2 D hD
    exact ⟨j, (ZFSet.pair_mem_prod.mp (hgi.1.1 h)).2, h⟩
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
  have key {G : ZFSet.{u}} (h : ∀ v, Node s B v → zfNat j ∈ dom v →
      Low V G D (code v (tail v B))) : Low V G D (code s B) := by
    intro r hr hrB
    obtain ⟨t, Y, hY, rfl, ht, hYB⟩ := cond_of_le hB hrB
    obtain ⟨v, hv, hjv⟩ := exists_long hY j
    have hvB := ht.trans hv hYB
    have hcv := hY.node hv
    obtain ⟨a, ha, hai, w, hw', hwv, hwa⟩ := h v hvB hjv _ (code_mem_P hcv)
      ((hB.node hvB).le_shrink hcv (tail_mono hYB))
    exact ⟨a, ha, hai, w, hw', ForcingPoset.Le.trans (poset := mathiasPoset V) hwv
      (code_le_code hY hcv hv (tail_subset _ _)), hwa⟩
  exact ⟨key fun v hv hjv ↦ ((hRi (hB.node hv)).mp (hBR v hv) j hjv D hD hDj).1,
    key fun v hv hjv ↦ ((hRi (hB.node hv)).mp (hBR v hv) j hjv D hD hDj).2⟩

/-- Pure decision for a row with two members. -/
private theorem exists_pure (hX : Cond V t X) (hD : D ∈ V) {c₀ c₁ : ZFSet.{u}}
    (hc : Digits c₀ c₁) (hT : SetTable (mathiasPoset V) (c₀ ∪ c₁) D) (hj : j ∈ ZFSet.omega) :
    ∃ Y, Cond V t Y ∧ Y ⊆ X ∧ ∃ i ∈ ZFSet.omega, ZFSet.pair j i ∈ c₀ ∪ c₁ ∧
      Low V D i (code t Y) := by
  obtain ⟨i₀, h0, hu0⟩ := hc.zero.1.2 j hj
  obtain ⟨i₁, h1, hu1⟩ := hc.one.1.2 j hj
  have hi0 := (ZFSet.pair_mem_prod.mp (hc.zero.1.1 h0)).2
  have hi1 := (ZFSet.pair_mem_prod.mp (hc.one.1.1 h1)).2
  obtain ⟨Y, hY, hYX, hd⟩ := decide_predense hX (LaverHitting.column_mem (mathiasPoset V) hD
    (trans omega_mem hi0))
  rcases hd with hd | hd
  · exact ⟨Y, hY, hYX, i₀, hi0, ZFSet.mem_union.mpr (.inl h0), low_iff.mpr hd⟩
  obtain ⟨Z, hZ, hZY, hd'⟩ := decide_predense hY (LaverHitting.column_mem (mathiasPoset V) hD
    (trans omega_mem hi1))
  rcases hd' with hd' | hd'
  · exact ⟨Z, hZ, fun _ h ↦ hYX (hZY h), i₁, hi1, ZFSet.mem_union.mpr (.inr h1), low_iff.mpr hd'⟩
  obtain ⟨i, _, hji, a, ha, haZ, hai⟩ := hT _ (code_mem_P hZ) j hj
  have hpre : IsPredenseBelow (mathiasPoset V) (column (mathiasPoset V) D i) a := fun r hr ↦
    ⟨a, ZFSet.mem_sep.mpr ⟨ha, hai⟩, r, hr.mem_left, .refl hr.mem_left, hr⟩
  rcases ZFSet.mem_union.mp hji with h | h
  · obtain rfl := hu0 _ h
    exact (hd a (ForcingPoset.Le.trans (poset := mathiasPoset V) haZ (hY.le_shrink hZ hZY))
      hpre).elim
  · obtain rfl := hu1 _ h
    exact (hd' a haZ hpre).elim

/-- The pure extensions `Y`, paired with an index `i`, for which the section of `D` at `i` is
predense below the condition with stem `t`. -/
private noncomputable def lowTable (V : Set ZFSet.{u}) [TransitiveModel V] : ZFSet.{u} :=
  ZFSet.pairSep (fun z w ↦ ∃ Y ∈ parts V ZFSet.omega.{u}, ∃ i ∈ ZFSet.omega.{u},
    ∃ t ∈ finSeqs ZFSet.omega.{u},
      ∃ D ∈ powersetIn V (ZFSet.prod (mathiasPoset V).P ZFSet.omega), z = ZFSet.pair Y i ∧
        w = ZFSet.pair t D ∧ ∃ q ∈ powersetIn V (finSeqs ZFSet.omega.{u}), q = code t Y ∧
          Low V D i q)
    (ZFSet.prod (parts V ZFSet.omega) ZFSet.omega)
    (ZFSet.prod (finSeqs ZFSet.omega) (powersetIn V (ZFSet.prod (mathiasPoset V).P ZFSet.omega)))

private theorem lowTable_mem : lowTable V ∈ V := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have hF : finSeqs ZFSet.omega.{u} ∈ V := finSeqs_mem_of_mem hw
  have hPF := powersetIn_mem hF
  have hI := parts_mem hw
  have hT := powersetIn_mem (prod_mem (mathiasPoset V).P_mem hw)
  have hlo := definable_low (V := V)
  have hco := definable_isCode (V := V)
  exact pairSep_mem (by zfdef [hlo, hco]) (prod_mem hI hw) (prod_mem hF hT)

private theorem mem_lowTable (hY : Y ∈ parts V ZFSet.omega) (hi : i ∈ ZFSet.omega)
    (ht : t ∈ finSeqs ZFSet.omega.{u})
    (hD : D ∈ powersetIn V (ZFSet.prod (mathiasPoset V).P ZFSet.omega)) :
    ZFSet.pair (ZFSet.pair Y i) (ZFSet.pair t D) ∈ lowTable V ↔ Low V D i (code t Y) := by
  have hF : finSeqs ZFSet.omega.{u} ∈ V := finSeqs_mem_of_mem omega_mem
  constructor
  · intro h
    obtain ⟨_, -, _, -, he, Y', -, i', -, t', -, D', -, h1, h2, _, -, rfl, h⟩ :=
      ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
    exact h
  · exact fun h ↦ ZFSet.mem_pairSep.mpr ⟨_, ZFSet.pair_mem_prod.mpr ⟨hY, hi⟩, _,
      ZFSet.pair_mem_prod.mpr ⟨ht, hD⟩, rfl, Y, hY, i, hi, t, ht, D, hD, rfl, rfl, _,
        code_mem_pow (trans hF ht) (trans (parts_mem omega_mem) hY), rfl, h⟩

/-- In the submodel there is a pure extension forcing a member of `H` into the named set. -/
private theorem exists_hit (hK : Model V θ K) (hI : parts V ZFSet.omega ∈ K)
    (hL : lowTable V ∈ K) {c₀ c₁ : ZFSet.{u}} (hc : Digits c₀ c₁)
    (hH : ∀ W ∈ K, MeetsSet (c₀ ∪ c₁) W → ∃ i ∈ W, i ∈ H) (hD : D ∈ K)
    (hDs : D ⊆ ZFSet.prod (mathiasPoset V).P ZFSet.omega)
    (hT : SetTable (mathiasPoset V) (c₀ ∪ c₁) D) (hX : Cond V t X) (hXK : X ∈ K)
    (htK : t ∈ K) : ∃ Z ∈ K, Z ⊆ X ∧ Cond V t Z ∧ ∃ i ∈ H, Low V D i (code t Z) := by
  have hωK := hK.omega_mem hI
  have hDV := hK.trans hD
  have hDp : D ∈ powersetIn V (ZFSet.prod (mathiasPoset V).P ZFSet.omega) :=
    (mem_powersetIn (prod_mem (mathiasPoset V).P_mem omega_mem)).mpr ⟨hDV, hDs⟩
  let S := ZFSet.sep (fun z ↦ ZFSet.pair z (ZFSet.pair t D) ∈ lowTable V)
    (ZFSet.prod (parts V ZFSet.omega) ZFSet.omega)
  have hS : S ∈ K := hK.sep (ProperIteration.prod_mem_submodel hK hI hωK)
    (PureDelta0.pair_mem 0 1 2) [ZFSet.pair t D, lowTable V] (by simp [hK.pair htK hD, hL])
    fun _ _ ↦ Iff.rfl
  have hSm {Y i} (hY : Y ∈ parts V ZFSet.omega) (hi : i ∈ ZFSet.omega) :
      ZFSet.pair Y i ∈ S ↔ Low V D i (code t Y) :=
    ZFSet.mem_sep.trans ((and_iff_right (ZFSet.pair_mem_prod.mpr ⟨hY, hi⟩)).trans
      (mem_lowTable hY hi hX.seq hDp))
  let W := ZFSet.sep (fun i ↦ ∃ Z ∈ parts V ZFSet.omega, Z ⊆ X ∧ ZFSet.pair Z i ∈ S) ZFSet.omega
  have hW : W ∈ K := hK.sep hωK (PureDelta0.bex 1 ((PureDelta0.subset 0 3).and
    (PureDelta0.pair_mem 0 1 4))) [parts V ZFSet.omega, X, S] (by simp [hI, hXK, hS])
    fun _ _ ↦ Iff.rfl
  obtain ⟨i, hi, hiH⟩ := hH W hW ⟨ZFSet.sep_subset, fun j hj ↦ by
    obtain ⟨Y, hY, hYX, i, hi, hji, h⟩ := exists_pure hX hDV hc hT hj
    exact ⟨i, ZFSet.mem_sep.mpr ⟨hi, Y, cond_parts hY, hYX, (hSm (cond_parts hY) hi).mpr h⟩, hji⟩⟩
  obtain ⟨hiω, hi⟩ := ZFSet.mem_sep.mp hi
  obtain ⟨Z, hZK, hZ, hZX, hZi⟩ := hK.witness hI (P := fun Z ↦ Z ⊆ X ∧ ZFSet.pair Z i ∈ S)
    ((PureDelta0.subset 0 1).and (PureDelta0.pair_mem 0 2 3)) [X, i, S]
    (by simp [hXK, hS, hK.countable_subset hωK isCountableIn_omega hiω]) (fun _ _ ↦ Iff.rfl) hi
  exact ⟨Z, hZK, hZX, cond_shrink hX hZ hZX, i, hiH, (hSm hZ hiω).mp hZi⟩

/-- The infinite sets `Y`, paired with a countable set `U`, such that `U` contains the members of
`A` compatible with the condition with stem `t` and infinite part `Y`. -/
private noncomputable def fewTable (V : Set ZFSet.{u}) [TransitiveModel V] : ZFSet.{u} :=
  ZFSet.pairSep (fun z w ↦ ∃ Y ∈ parts V ZFSet.omega.{u},
    ∃ U ∈ powersetIn V (mathiasPoset V).P, ∃ t ∈ finSeqs ZFSet.omega.{u},
      ∃ A ∈ powersetIn V (mathiasPoset V).P, z = ZFSet.pair Y U ∧ w = ZFSet.pair t A ∧
        IsCountableIn V U ∧ ∃ q ∈ powersetIn V (finSeqs ZFSet.omega.{u}), q = code t Y ∧
          ∀ a ∈ A, (∃ r ∈ (mathiasPoset V).P, ZFSet.pair r q ∈ (mathiasPoset V).le ∧
            ZFSet.pair r a ∈ (mathiasPoset V).le) → a ∈ U)
    (ZFSet.prod (parts V ZFSet.omega) (powersetIn V (mathiasPoset V).P))
    (ZFSet.prod (finSeqs ZFSet.omega) (powersetIn V (mathiasPoset V).P))

private theorem fewTable_mem : fewTable V ∈ V := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have hF : finSeqs ZFSet.omega.{u} ∈ V := finSeqs_mem_of_mem hw
  have hPF := powersetIn_mem hF
  have hI := parts_mem hw
  have hP := (mathiasPoset V).P_mem
  have hL := (mathiasPoset V).le_mem
  have hPP := powersetIn_mem hP
  have hct := definable1_isCountableIn (M := V)
  have hco := definable_isCode (V := V)
  exact pairSep_mem (by zfdef [hct, hco]) (prod_mem hI hPP) (prod_mem hF hPP)

private theorem mem_fewTable (hY : Y ∈ parts V ZFSet.omega)
    (hU : W ∈ powersetIn V (mathiasPoset V).P) (ht : t ∈ finSeqs ZFSet.omega.{u})
    (hA : A ∈ powersetIn V (mathiasPoset V).P) :
    ZFSet.pair (ZFSet.pair Y W) (ZFSet.pair t A) ∈ fewTable V ↔ IsCountableIn V W ∧
      ∀ a ∈ A, (mathiasPoset V).Compat (code t Y) a → a ∈ W := by
  have hF : finSeqs ZFSet.omega.{u} ∈ V := finSeqs_mem_of_mem omega_mem
  constructor
  · intro h
    obtain ⟨_, -, _, -, he, Y', -, i', -, t', -, D', -, h1, h2, hc, _, -, rfl, h⟩ :=
      ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
    exact ⟨hc, h⟩
  · exact fun ⟨hc, h⟩ ↦ ZFSet.mem_pairSep.mpr ⟨_, ZFSet.pair_mem_prod.mpr ⟨hY, hU⟩, _,
      ZFSet.pair_mem_prod.mpr ⟨ht, hA⟩, rfl, Y, hY, W, hU, t, ht, A, hA, rfl, rfl, hc, _,
        code_mem_pow (trans hF ht) (trans (parts_mem omega_mem) hY), rfl, h⟩

/-- In the submodel there is a pure extension below which the members in the submodel of a given
maximal antichain are predense. -/
private theorem exists_few (hK : Model V θ K) (hI : parts V ZFSet.omega ∈ K)
    (hL : fewTable V ∈ K) (hPP : powersetIn V (mathiasPoset V).P ∈ K) (hA : A ∈ K)
    (hAm : (mathiasPoset V).IsMaxAntichain A) (hX : Cond V t X) (hXK : X ∈ K) (htK : t ∈ K) :
    ∃ Z ∈ K, Z ⊆ X ∧ Cond V t Z ∧ IsPredenseBelow (mathiasPoset V) (A ∩ K) (code t Z) := by
  have hAV := hK.trans hA
  have hAp : A ∈ powersetIn V (mathiasPoset V).P :=
    (mem_powersetIn (mathiasPoset V).P_mem).mpr ⟨hAV, hAm.1.1⟩
  let S := ZFSet.sep (fun z ↦ ZFSet.pair z (ZFSet.pair t A) ∈ fewTable V)
    (ZFSet.prod (parts V ZFSet.omega) (powersetIn V (mathiasPoset V).P))
  have hS : S ∈ K := hK.sep (ProperIteration.prod_mem_submodel hK hI hPP)
    (PureDelta0.pair_mem 0 1 2) [ZFSet.pair t A, fewTable V] (by simp [hK.pair htK hA, hL])
    fun _ _ ↦ Iff.rfl
  have hSm {Y U} (hY : Y ∈ parts V ZFSet.omega) (hU : U ∈ powersetIn V (mathiasPoset V).P) :
      ZFSet.pair Y U ∈ S ↔ IsCountableIn V U ∧
        ∀ a ∈ A, (mathiasPoset V).Compat (code t Y) a → a ∈ U :=
    ZFSet.mem_sep.trans ((and_iff_right (ZFSet.pair_mem_prod.mpr ⟨hY, hU⟩)).trans
      (mem_fewTable hY hU hX.seq hAp))
  obtain ⟨Z, hZK, hZ, hZX, hex⟩ := hK.witness hI (P := fun Z ↦ Z ⊆ X ∧
      ∃ U ∈ powersetIn V (mathiasPoset V).P, ZFSet.pair Z U ∈ S)
    ((PureDelta0.subset 0 1).and (PureDelta0.bex 2 (PureDelta0.pair_mem 1 0 4)))
    [X, powersetIn V (mathiasPoset V).P, S] (by simp [hXK, hS, hPP]) (fun _ _ ↦ Iff.rfl) (by
      obtain ⟨B, hB, hBX, hc⟩ := exists_countable hX hAV hAm.1
      have hU : ZFSet.sep (fun a ↦ (mathiasPoset V).Compat (code t B) a) A ∈
          powersetIn V (mathiasPoset V).P :=
        (mem_powersetIn (mathiasPoset V).P_mem).mpr ⟨compatible_mem hAV (code_mem_P hB),
          fun _ h ↦ hAm.1.1 (ZFSet.sep_subset h)⟩
      exact ⟨B, cond_parts hB, hBX, _, hU, (hSm (cond_parts hB) hU).mpr
        ⟨hc, fun a ha h ↦ ZFSet.mem_sep.mpr ⟨ha, h⟩⟩⟩)
  obtain ⟨U, hUK, hU, hZU⟩ := hK.witness hPP (P := fun U ↦ ZFSet.pair Z U ∈ S)
    (PureDelta0.pair_mem 1 0 2) [Z, S] (by simp [hZK, hS]) (fun _ _ ↦ Iff.rfl) hex
  obtain ⟨hUc, hUa⟩ := (hSm hZ hU).mp hZU
  refine ⟨Z, hZK, hZX, cond_shrink hX hZ hZX, fun r hr ↦ ?_⟩
  obtain ⟨a, ha, w, hw, hwr, hwa⟩ := hAm.2 r hr.mem_left
  exact ⟨a, ZFSet.mem_inter.mpr ⟨ha, hK.countable_subset hUK hUc
    (hUa a ha ⟨w, hw, ForcingPoset.Le.trans (poset := mathiasPoset V) hwr hr, hwa⟩)⟩,
      w, hw, hwr, hwa⟩

/-- Natural numbers inject into the conditions. -/
private theorem omega_injects : HasInjectionIn V ZFSet.omega (mathiasPoset V).P := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have hF : finSeqs ZFSet.omega.{u} ∈ V := finSeqs_mem_of_mem hw
  have hI := parts_mem hw
  have hco := definable_isCode (V := V)
  have hta : Definable3 V fun Y t B ↦ Y = tail t B := definable_eq_tail 0 1 2
  let R (n q : ZFSet.{u}) : Prop := ∃ t ∈ finSeqs ZFSet.omega.{u}, (∀ z ∈ t, z = ZFSet.pair ∅ n) ∧
    ZFSet.pair ∅ n ∈ t ∧ ∃ Y ∈ parts V ZFSet.omega, Y = tail t ZFSet.omega ∧ q = code t Y
  have hR {n q} (hn : n ∈ ZFSet.omega) : R n q ↔
      Cond V (snoc ∅ n) (tail (snoc ∅ n) ZFSet.omega) ∧
        q = code (snoc ∅ n) (tail (snoc ∅ n) ZFSet.omega) := by
    have hc : Cond V (snoc ∅ n) (tail (snoc ∅ n) ZFSet.omega) :=
      cond_top.node (.step .base hn ((cond_top (N := V)).above n hn))
    have hd : dom (∅ : ZFSet.{u}) = ∅ := by
      ext z
      simp [mem_dom]
    have hs : snoc ∅ n = {ZFSet.pair ∅ n} := by
      ext z
      simp [snoc, hd]
    constructor
    · rintro ⟨t, ht, h1, h2, Y, hY, rfl, rfl⟩
      obtain rfl : t = snoc ∅ n := by
        ext z
        rw [hs, ZFSet.mem_singleton]
        exact ⟨h1 z, fun h ↦ h ▸ h2⟩
      exact ⟨hc, rfl⟩
    · rintro ⟨-, rfl⟩
      exact ⟨_, hc.seq, by simp [hs], by simp [hs], _, cond_parts hc, rfl, rfl⟩
  let f := ZFSet.pairSep R ZFSet.omega (mathiasPoset V).P
  have hf {n q} : ZFSet.pair n q ∈ f ↔ n ∈ ZFSet.omega ∧ q ∈ (mathiasPoset V).P ∧ R n q := by
    constructor
    · intro h
      obtain ⟨_, h1, _, h2, he, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨h1, h2, h⟩
    · exact fun ⟨h1, h2, h⟩ ↦ ZFSet.mem_pairSep.mpr ⟨_, h1, _, h2, rfl, h⟩
  refine ⟨f, pairSep_mem (by unfold R; zfdef [hco, hta]) hw (mathiasPoset V).P_mem,
    ⟨fun z hz ↦ ?_, fun n hn ↦ ?_⟩, fun n hn m hm q _ hnq hmq ↦ ?_⟩
  · obtain ⟨x, hx, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩
  · have hc : Cond V (snoc ∅ n) (tail (snoc ∅ n) ZFSet.omega) :=
      cond_top.node (.step .base hn ((cond_top (N := V)).above n hn))
    exact ⟨_, hf.mpr ⟨hn, code_mem_P hc, (hR hn).mpr ⟨hc, rfl⟩⟩,
      fun q hq ↦ ((hR hn).mp (hf.mp hq).2.2).2⟩
  · obtain ⟨h1, h2⟩ := (hR hn).mp (hf.mp hnq).2.2
    obtain ⟨h3, h4⟩ := (hR hm).mp (hf.mp hmq).2.2
    have h5 : snoc ∅ n = snoc ∅ m := (h1.code_inj h3 (h2.symm.trans h4)).1
    have h6 : ZFSet.pair (dom ∅) n ∈ snoc ∅ m := h5 ▸ ZFSet.mem_insert _ _
    rcases ZFSet.mem_insert_iff.mp h6 with h | h
    · exact (ZFSet.pair_inj.mp h).2
    · exact (ZFSet.notMem_empty _ h).elim

private theorem rowPreservingFor_of_mem {c₀ c₁ : ZFSet.{u}} (hc : Digits c₀ c₁)
    (hEV : c₀ ∪ c₁ ∈ V) : RowPreservingFor V (mathiasPoset V) (c₀ ∪ c₁) := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have hP := (mathiasPoset V).P_mem
  have hLe := (mathiasPoset V).le_mem
  suffices h : RowPreservingOn V (mathiasPoset V) (c₀ ∪ c₁) ∅ from @h.rowPreservingFor
  refine ProperIteration.rowPreservingOn_of_param omega_injects
    (pair_mem (pair_mem (parts_mem hw) (pair_mem lowTable_mem fewTable_mem))
      (pair_mem (powersetIn_mem hP) (finSeqs_mem_of_mem hw)))
    fun θ N hm hcN hPN hleN hEN _ H hH _ hit p hpN hp ↦ ?_
  obtain ⟨hcN, hcN'⟩ := hm.unpair hcN
  obtain ⟨hIN, hcN⟩ := hm.unpair hcN
  obtain ⟨hLN, hFN⟩ := hm.unpair hcN
  obtain ⟨hPPN, hSN⟩ := hm.unpair hcN'
  have hωN := hm.omega_mem hpN
  have hSs := hm.countable_subset hSN isCountableIn_finSeqs_omega
  have hNV : N ∈ V := hm.elem.1
  obtain ⟨s, X, hX, rfl⟩ := mem_mathiasP.mp hp
  have hXN : X ∈ N := by
    have h : ZFSet.sep (fun k ↦ ∃ t ∈ code s X, t = snoc s k) ZFSet.omega ∈ N :=
      hm.sep hωN (PureDelta0.bex 1 (PureDelta0.isSnoc 3 1 0)) [code s X, s]
        (by simp [hpN, hSs hX.seq]) fun _ _ ↦ Iff.rfl
    convert h using 1
    ext k
    rw [ZFSet.mem_sep]
    refine ⟨fun hk ↦ ⟨hX.inf.1 hk, _, ?_, rfl⟩, ?_⟩
    · exact ZFSet.mem_sep.mpr ⟨(hX.node (.step .base hk (hX.above k hk))).seq, k, hk, rfl⟩
    · rintro ⟨-, t, ht, rfl⟩
      obtain ⟨-, l, hl, he⟩ := ZFSet.mem_sep.mp ht
      have h6 : ZFSet.pair (dom s) k ∈ snoc s l := he ▸ ZFSet.mem_insert _ _
      rcases ZFSet.mem_insert_iff.mp h6 with h | h
      · exact (ZFSet.pair_inj.mp h).2 ▸ hl
      · exact (ZFSet.mem_irrefl _ (mem_dom.mpr ⟨_, h⟩)).elim
  have hD' {D : ZFSet.{u}} (hD : D ∈ N) :
      D ∩ ZFSet.prod (mathiasPoset V).P ZFSet.omega ∈ N :=
    hm.sep hD (PureDelta0.mem 0 1) [ZFSet.prod (mathiasPoset V).P ZFSet.omega]
      (by simpa using ProperIteration.prod_mem_submodel hm hPN hωN) fun _ _ ↦ Iff.rfl
  have hTab {D : ZFSet.{u}} (hT : SetTable (mathiasPoset V) (c₀ ∪ c₁) D) :
      SetTable (mathiasPoset V) (c₀ ∪ c₁) (D ∩ ZFSet.prod (mathiasPoset V).P ZFSet.omega) :=
    fun R hR m hm ↦
      let ⟨i, hi, hmi, a, ha, haR, hai⟩ := hT R hR m hm
      ⟨i, hi, hmi, a, ha, haR, ZFSet.mem_inter.mpr ⟨hai, ZFSet.pair_mem_prod.mpr ⟨ha, hi⟩⟩⟩
  -- the conditions which put a member of `H` into the set named by `D`
  let G₁ := ZFSet.pairSep (fun a D ↦ (∀ R ∈ (mathiasPoset V).P, ∀ m ∈ ZFSet.omega.{u},
    ∃ i ∈ ZFSet.omega.{u}, ZFSet.pair m i ∈ c₀ ∪ c₁ ∧ ∃ a ∈ (mathiasPoset V).P,
      ZFSet.pair a R ∈ (mathiasPoset V).le ∧ ZFSet.pair a i ∈ D) → ∃ i ∈ H, ZFSet.pair a i ∈ D)
    (mathiasPoset V).P N
  have hG₁ : G₁ ∈ V := pairSep_mem (by zfdef) hP hNV
  have hG₁m {a D} (ha : a ∈ (mathiasPoset V).P) (hD : D ∈ N) : ZFSet.pair a D ∈ G₁ ↔
      (SetTable (mathiasPoset V) (c₀ ∪ c₁) D → ∃ i ∈ H, ZFSet.pair a i ∈ D) := by
    constructor
    · intro h
      obtain ⟨_, -, _, -, he, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact h
    · exact fun h ↦ ZFSet.mem_pairSep.mpr ⟨_, ha, _, hD, rfl, h⟩
  -- the members in `N` of the antichain `D`
  have han : Definable1 V (mathiasPoset V).IsMaxAntichain :=
    (((mathiasPoset V).delta0_isAntichain 0).toDefinable.and
      (DefinablePred.ball_const (TransitiveModel.trans (M := V)) hP
        (Delta0Pred.bex (TransitiveModel.trans (M := V)) 1
          ((mathiasPoset V).delta0_compat 1 0)).toDefinable)).of_iff fun _ _ ↦ Iff.rfl
  let G₂ := ZFSet.pairSep (fun a D ↦ (mathiasPoset V).IsMaxAntichain D → a ∈ D ∧ a ∈ N)
    (mathiasPoset V).P N
  have hG₂ : G₂ ∈ V := pairSep_mem (by zfdef [han]) hP hNV
  have hG₂m {a D} (ha : a ∈ (mathiasPoset V).P) (hD : D ∈ N) : ZFSet.pair a D ∈ G₂ ↔
      ((mathiasPoset V).IsMaxAntichain D → a ∈ D ∧ a ∈ N) := by
    constructor
    · intro h
      obtain ⟨_, -, _, -, he, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact h
    · exact fun h ↦ ZFSet.mem_pairSep.mpr ⟨_, ha, _, hD, rfl, h⟩
  obtain ⟨B, hBX, hB, hBG⟩ := exists_fused hm hIN hG₁ hG₂ hX hXN (fun D hD t Y hY hc' ↦ by
      by_cases hT : SetTable (mathiasPoset V) (c₀ ∪ c₁) D
      · obtain ⟨Z, hZ, hZY, hcZ, i, hiH, hl⟩ := exists_hit hm hIN hLN hc hit (hD' hD)
          (fun _ h ↦ (ZFSet.mem_inter.mp h).2) (hTab hT) hc' hY (hSs hc'.seq)
        refine ⟨Z, hZ, hZY, hcZ, fun r hr hrZ ↦ ?_⟩
        obtain ⟨a, ha, hai, h⟩ := hl r hr hrZ
        exact ⟨a, ha, (hG₁m ha hD).mpr fun _ ↦ ⟨i, hiH, (ZFSet.mem_inter.mp hai).1⟩, h⟩
      · exact ⟨Y, hY, fun _ h ↦ h, hc', fun r hr _ ↦ ⟨r, hr, (hG₁m hr hD).mpr fun h ↦
          (hT h).elim, r, hr,
            (mathiasPoset V).le_refl r hr, (mathiasPoset V).le_refl r hr⟩⟩)
    (fun D hD t Y hY hc' ↦ by
      by_cases hT : (mathiasPoset V).IsMaxAntichain D
      · obtain ⟨Z, hZ, hZY, hcZ, hl⟩ := exists_few hm hIN hFN hPPN hD hT hc' hY (hSs hc'.seq)
        refine ⟨Z, hZ, hZY, hcZ, fun r _ hrZ ↦ ?_⟩
        obtain ⟨a, ha, h⟩ := hl r hrZ
        have haD := ZFSet.mem_inter.mp ha
        have haP := hT.1.1 haD.1
        exact ⟨a, haP, (hG₂m haP hD).mpr fun _ ↦ haD, h⟩
      · exact ⟨Y, hY, fun _ h ↦ h, hc', fun r hr _ ↦ ⟨r, hr, (hG₂m hr hD).mpr fun h ↦
          (hT h).elim, r, hr,
            (mathiasPoset V).le_refl r hr, (mathiasPoset V).le_refl r hr⟩⟩)
  refine ⟨code s B, hX.le_shrink hB hBX, ⟨code_mem_P hB, fun E hE hEP hEd r hr ↦ ?_⟩,
    fun D hD hT r hr ↦ ?_⟩
  · obtain ⟨A, hA, hAm, hAE⟩ := elemSubmodel_exists_maxAntichain_in hm.mem hm.regular hm.elem.2.2
      (mathiasPoset V) hPN hleN hE hEP hEd
    obtain ⟨a, ha, haA, h⟩ := (hBG A hA).2 r hr.mem_left hr
    obtain ⟨h1, h2⟩ := (hG₂m ha hA).mp haA hAm
    exact ⟨a, ZFSet.mem_inter.mpr ⟨hAE h1, h2⟩, h⟩
  · obtain ⟨a, ha, haD, h⟩ := (hBG D hD).1 r hr.mem_left hr
    exact ⟨a, ZFSet.mem_sep.mpr ⟨ha, (hG₁m ha hD).mp haD hT⟩, h⟩

/-- **Mathias forcing keeps escapes.** -/
theorem mathiasPoset_keepsEscape : KeepsEscape V (mathiasPoset V) := fun c₀ c₁ hc ↦ by
  by_cases hEV : c₀ ∪ c₁ ∈ V
  · exact rowPreservingFor_of_mem hc hEV
  · intro _ _ _ _ hN _ _ hEN
    exact (hEV (TransitiveModel.trans hN.1 hEN)).elim

assert_standard_axioms mathiasPoset_keepsEscape

end TopologyByExample.Forcing.TrivialInPowerRows
