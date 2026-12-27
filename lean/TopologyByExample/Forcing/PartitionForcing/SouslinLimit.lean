/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Iterate
public import TopologyByExample.Forcing.PartitionForcing.SouslinIterate
import TopologyByExample.Forcing.PartitionForcing.LabelFusion

/-!
# Souslin trees at limits of countable support iterations

If a Souslin tree is still Souslin in the extensions at all earlier stages of a proper countable
support iteration, then it is Souslin in the extension at a limit stage. We conclude that
iterations of finitely decisive posets preserve Souslin trees.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.PartitionForcing

open TransitiveModel PPointLimit PPointLimit.Setup

/-- Below `s` and compatibly with the prefix `v` the node `x` can be put into the named set. -/
def Reach {V : Set ZFSet.{u}} [TransitiveModel V] (Q : ForcingPoset V) (E k s x v : ZFSet.{u}) :
    Prop :=
  ∃ r ∈ Q.P, Q.Le r s ∧ Q.Le v (restrict r k) ∧ ZFSet.pair r x ∈ E

/-- All nodes above level `γ` can be reached densely below the prefix `v`. -/
def Level {V : Set ZFSet.{u}} [TransitiveModel V] (Q : ForcingPoset V) (T E k s v γ : ZFSet.{u}) :
    Prop :=
  ∀ x ∈ T, γ ⊆ dom x → ∀ u ∈ Q.P, u = restrict u k → Q.Le u v →
    ∃ w ∈ Q.P, w = restrict w k ∧ Q.Le w u ∧ Reach Q E k s x w

/-- The operations for finding conditions and nodes inside a submodel. -/
structure SouslinClosed {V : Set ZFSet.{u}} [TransitiveModel V] (N : ZFSet.{u})
    (Q : ForcingPoset V) (β T E : ZFSet.{u}) : Prop where
  first : ClosedSections N Q.P [β, Q.P] fun ν ↦ ν 0 = restrict (ν 0) (ν 1) ∧
    ((∃ γ ∈ aleph1In V, Level Q T E (ν 1) (ν 2) (ν 0) γ) ∨ ∀ u ∈ Q.P, u = restrict u (ν 1) →
      Q.Le u (ν 0) → ¬ ∃ γ ∈ aleph1In V, Level Q T E (ν 1) (ν 2) u γ)
  level : ClosedSections N (aleph1In V) [β, Q.P, Q.P] fun ν ↦ Level Q T E (ν 1) (ν 2) (ν 3) (ν 0)
  second : ClosedSections N Q.P [β, Q.P, T] fun ν ↦ ν 0 = restrict (ν 0) (ν 1) ∧
    (Reach Q E (ν 1) (ν 2) (ν 3) (ν 0) ∨ ∀ u ∈ Q.P, u = restrict u (ν 1) →
      Q.Le u (ν 0) → ¬ Reach Q E (ν 1) (ν 2) (ν 3) u)
  witness : ClosedSections N Q.P [β, Q.P, T, Q.P] fun ν ↦ Q.Le (ν 0) (ν 2) ∧
    Q.Le (ν 4) (restrict (ν 0) (ν 1)) ∧ ZFSet.pair (ν 0) (ν 3) ∈ E

/-- A single parameter makes all operations available. -/
theorem exists_souslinCode {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
    {β T E : ZFSet.{u}} (hβ : β ∈ V) (hT : T ∈ V) (hE : E ∈ V) :
    ∃ C ∈ V, ∀ θ N, Model V θ N → C ∈ N → SouslinClosed N Q β T E := by
  have hP := Q.P_mem
  have h1 := aleph1In_mem (M := V)
  have hle := definable_le Q
  obtain ⟨T₁, h₁, hT₁⟩ := code_sections (V := V) (domains := [β, Q.P]) hP
    (by simp [hβ, hP]) (R := fun ν ↦ ν 0 = restrict (ν 0) (ν 1) ∧
    ((∃ γ ∈ aleph1In V, Level Q T E (ν 1) (ν 2) (ν 0) γ) ∨ ∀ u ∈ Q.P, u = restrict u (ν 1) →
      Q.Le u (ν 0) → ¬ ∃ γ ∈ aleph1In V, Level Q T E (ν 1) (ν 2) u γ))
    (by unfold Level Reach; zfdef [hle])
  obtain ⟨T₂, h₂, hT₂⟩ := code_sections (V := V) (domains := [β, Q.P, Q.P]) h1
    (by simp [hβ, hP]) (R := fun ν ↦ Level Q T E (ν 1) (ν 2) (ν 3) (ν 0))
    (by unfold Level Reach; zfdef [hle])
  obtain ⟨T₃, h₃, hT₃⟩ := code_sections (V := V) (domains := [β, Q.P, T]) hP
    (by simp [hβ, hP, hT]) (R := fun ν ↦ ν 0 = restrict (ν 0) (ν 1) ∧
    (Reach Q E (ν 1) (ν 2) (ν 3) (ν 0) ∨ ∀ u ∈ Q.P, u = restrict u (ν 1) →
      Q.Le u (ν 0) → ¬ Reach Q E (ν 1) (ν 2) (ν 3) u)) (by unfold Reach; zfdef [hle])
  obtain ⟨T₄, h₄, hT₄⟩ := code_sections (V := V) (domains := [β, Q.P, T, Q.P]) hP
    (by simp [hβ, hP, hT]) (R := fun ν ↦ Q.Le (ν 0) (ν 2) ∧
    Q.Le (ν 4) (restrict (ν 0) (ν 1)) ∧ ZFSet.pair (ν 0) (ν 3) ∈ E) (by zfdef [hle])
  refine ⟨_, pair_mem h₁ (pair_mem h₂ (pair_mem h₃ h₄)), fun θ N hm hN ↦ ?_⟩
  obtain ⟨n₁, hN⟩ := elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 hN
  obtain ⟨n₂, hN⟩ := elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 hN
  obtain ⟨n₃, n₄⟩ := elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 hN
  exact ⟨hT₁ θ N hm n₁, hT₂ θ N hm n₂, hT₃ θ N hm n₃, hT₄ θ N hm n₄⟩

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ}
  {β k s p q T E θ N δ e : ZFSet.{u}} {hβ : β ∈ insert κ κ} {hk : k ∈ insert κ κ}
  {G : Set ZFSet.{u}}

/-- A generic filter containing an `N`-generic condition meets `N` in a condition with a given
property, provided that some member of the filter has it. -/
theorem meets_submodel {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
    {A q N : ZFSet.{u}} {G : Set ZFSet.{u}} (hN : N ∈ V) (hA : A ∈ V) (hAN : A ∈ N)
    {R : ZFSet.{u} → Prop}
    (hAR : ∀ v, v ∈ A ↔ v ∈ Q.P ∧ (R v ∨ ∀ u, Q.Le u v → ¬ R u))
    (hd : ∀ u v, Q.Le u v → R v → R u) (hG : IsGeneric Q G) (hqG : q ∈ G)
    (hq : IsNGenericIn V Q N q) (hR : ∃ u ∈ G, R u) : ∃ v ∈ G, v ∈ N ∧ R v := by
  obtain ⟨v, hv, h⟩ := generic_meets_dense_inter_submodel Q hN hA hAN
    (fun v hv ↦ ((hAR v).mp hv).1) (fun v hv ↦ by
      by_cases h : ∃ u, Q.Le u v ∧ R u
      · obtain ⟨u, hu, h⟩ := h
        exact ⟨u, (hAR u).mpr ⟨hu.mem_left, .inl h⟩, hu⟩
      · push Not at h
        exact ⟨v, (hAR v).mpr ⟨hv, .inr h⟩, .refl hv⟩) hq hG hqG
  obtain ⟨hvA, hvN⟩ := ZFSet.mem_inter.mp h
  obtain ⟨u, hu, hRu⟩ := hR
  obtain ⟨w, -, hwv, hwu⟩ := hG.directed hv hu
  exact ⟨v, hv, hvN, ((hAR v).mp hvA).2.resolve_right fun h ↦ h w hwv (hd _ _ hwu hRu)⟩

/-- In the extension at stage `k`, some level bounds the nodes which cannot be reached. -/
private theorem exists_generic_level (hkb : k ⊆ β) (hT : T ∈ M.carrier)
    (hE : Marks (P S hβ) p T E) (hs : (P S hβ).Le s p) (hG : IsGeneric (P S hk) G)
    (hg : restrict s k ∈ G) (hTS : IsBinarySouslinTreeIn (M.extend _ hG).carrier T)
    (h1 : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier) :
    ∃ u ∈ G, ∃ γ ∈ aleph1In M.carrier, Level (P S hβ) T E k s u γ := by
  have hP := (P S hβ).P_mem
  have hEm := hE.mem
  have hkV := csIter_mem_M S hk
  have hsV : s ∈ M.carrier := trans hP hs.mem_left
  have hle := definable_le (P S hβ)
  have hle' := definable_le (P S hk)
  have h1M := aleph1In_mem (M := M.carrier)
  let W := (M.extend _ hG).carrier
  have hVW : M.carrier ⊆ W := subset_genericExtension _ hG.one_mem
  have hPW := hVW hP
  have hLW := hVW (P S hβ).le_mem
  have hEW := hVW hEm
  have hkW := hVW hkV
  have hsW := hVW hsV
  have hGW : genericSet (P S hk) G ∈ W := genericSet_mem_genericExtension _ hG.toIsFilter
  have hgs {t} : t ∈ genericSet (P S hk) G ↔ t ∈ G := mem_genericSet hG.subset
  obtain ⟨γ, hγ, hall⟩ := hTS.exists_level (hVW hT) (P := fun x ↦ ∃ r ∈ (P S hβ).P,
    ZFSet.pair r s ∈ (P S hβ).le ∧ restrict r k ∈ genericSet (P S hk) G ∧ ZFSet.pair r x ∈ E)
    (by zfdef) (fun y _ z hz hyz ⟨r, hr, hrs, hrG, h⟩ ↦
      ⟨r, hr, hrs, hrG, hE.up _ _ _ hz h hyz⟩) (fun x hx ↦ by
      have hxV : x ∈ M.carrier := trans hT hx
      obtain ⟨v, hv, ⟨r, hr, hrs, hvr, y, hy, hxy, h⟩, -⟩ := hG.meets_definable_denseBelow hg
        (Q := fun v ↦ ∃ r ∈ (P S hβ).P, (P S hβ).Le r s ∧ (P S hk).Le v (restrict r k) ∧
          ∃ y ∈ T, x ⊆ y ∧ ZFSet.pair r y ∈ E) (by zfdef [hle, hle']) (fun v hv hvs ↦ by
          obtain ⟨-, he, hcs, -⟩ := csIterConcat_props S hk hβ hkb hv hs.mem_left hvs
          obtain ⟨r, hr, y, hy, hxy, h⟩ := hE.dense _ (hcs.trans hs) x hx
          have hrv := csIter_le_restrict S hk hβ hr
          rw [he] at hrv
          exact ⟨_, hrv.mem_left, hrv, r, hr.mem_left, hr.trans hcs, .refl hrv.mem_left, y, hy,
            hxy, h⟩)
      exact ⟨y, hy, hxy, r, hr, hrs, hgs.mpr (hG.upward hv hvr.mem_right hvr), h⟩)
  have hγ' : γ ∈ aleph1In M.carrier := h1 ▸ hγ
  have hγV : γ ∈ M.carrier := trans h1M hγ'
  have hI : ZFSet.sep (fun x ↦ γ ⊆ dom x) T ∈ M.carrier := sep_mem_of_definable (by zfdef) hT
  obtain ⟨u, hu, -, hd⟩ := simultaneous_dense hG hG.one_mem hI
    (R := fun x v ↦ ∃ r ∈ (P S hβ).P, (P S hβ).Le r s ∧ (P S hk).Le v (restrict r k) ∧
      ZFSet.pair r x ∈ E) (by zfdef [hle, hle'])
    (fun x _ t ⟨r, hr, hrs, htr, h⟩ v hv ↦ ⟨r, hr, hrs, hv.trans htr, h⟩) (fun x hx ↦ by
      obtain ⟨hx, hγx⟩ := ZFSet.mem_sep.mp hx
      obtain ⟨r, hr, hrs, hrG, h⟩ := hall x hx hγx
      exact ⟨_, hgs.mp hrG, r, hr, hrs, .refl (hG.subset (hgs.mp hrG)), h⟩)
  have hpre {t} := prefix_iff (S := S) (hβ := hβ) (t := t) hk hkb
  refine ⟨u, hu, γ, hγ', fun x hx hγx v hv hvk hvu ↦ ?_⟩
  obtain ⟨w, hwv, r, hr, hrs, hwr, h⟩ := hd x (ZFSet.mem_sep.mpr ⟨hx, hγx⟩) v
    ((csIter_le_iff_of_mem S hk hβ hkb (hpre.mpr ⟨hv, hvk⟩) (hG.subset hu)).mp hvu)
  have hw := hpre.mp hwv.mem_left
  exact ⟨w, hw.1, hw.2, lift_le hβ hkb hwv, r, hr, hrs, lift_le hβ hkb hwr, h⟩

/-- A condition of `N` can be extended in `N`, compatibly with a generic filter containing an
`N`-generic condition, to put a listed node into the named set. -/
private theorem next_node (hkb : k ⊆ β) (hT : T ∈ M.carrier) (hE : Marks (P S hβ) p T E)
    (hm : Model M.carrier θ N) (hcl : SouslinClosed N (P S hβ) β T E)
    (hL : NodeList M.carrier T N δ e) (hkN : k ∈ N) (hkβ : k ∈ β) (hsN : s ∈ N)
    (hs : (P S hβ).Le s p) (hG : IsGeneric (P S hk) G)
    (hg : restrict s k ∈ G) (hTS : IsBinarySouslinTreeIn (M.extend _ hG).carrier T)
    (h1 : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier) (hqG : q ∈ G)
    (hq : IsNGenericIn M.carrier (P S hk) N q) (i : ℕ) :
    ∃ r ∈ N, (P S hβ).Le r s ∧ restrict r k ∈ G ∧ ZFSet.pair r (apply e (zfNat i)) ∈ E := by
  have hpre {t} := prefix_iff (S := S) (hβ := hβ) (t := t) hk hkb
  have hle {u v} (hu : u ∈ (P S hk).P) (hv : v ∈ (P S hk).P) :=
    csIter_le_iff_of_mem S hk hβ hkb hu hv
  have hF {R : ZFSet.{u} → Prop} (v) : v ∈ ZFSet.sep (fun v ↦ v = restrict v k ∧
      (R v ∨ ∀ u ∈ (P S hβ).P, u = restrict u k → (P S hβ).Le u v → ¬ R u)) (P S hβ).P ↔
      v ∈ (P S hk).P ∧ (R v ∨ ∀ u, (P S hk).Le u v → ¬ R u) := by
    rw [ZFSet.mem_sep, ← and_assoc, ← hpre]
    refine and_congr_right fun hv ↦ or_congr_right ⟨fun h u hu ↦ ?_, fun h u hu huk huv ↦ ?_⟩
    · have := hpre.mp hu.mem_left
      exact h u this.1 this.2 (lift_le hβ hkb hu)
    · exact h u ((hle (hpre.mpr ⟨hu, huk⟩) hv).mp huv)
  have hA := hcl.first [k, s] (.cons ⟨hkN, hkβ⟩ (.cons ⟨hsN, hs.mem_left⟩ .nil))
  obtain ⟨v, hvG, hvN, hv⟩ := meets_submodel hm.elem.1 (hm.trans hA) hA
    (hF (R := fun v ↦ ∃ γ ∈ aleph1In M.carrier, Level (P S hβ) T E k s v γ))
    (fun u v huv ⟨γ, hγ, h⟩ ↦ ⟨γ, hγ, fun x hx hγx w hw hwk hwu ↦
      h x hx hγx w hw hwk (hwu.trans (lift_le hβ hkb huv))⟩) hG hqG hq
    (exists_generic_level hkb hT hE hs hG hg hTS h1)
  have hvP := (hpre.mp (hG.subset hvG)).1
  obtain ⟨γ, hγN, hγ⟩ := hm.pick (hcl.level [k, s, v] (.cons ⟨hkN, hkβ⟩
    (.cons ⟨hsN, hs.mem_left⟩ (.cons ⟨hvN, hvP⟩ .nil)))) (by
      obtain ⟨γ, hγ, h⟩ := hv
      exact ⟨γ, ZFSet.mem_sep.mpr ⟨hγ, h⟩⟩)
  obtain ⟨hγ1, hγ⟩ := ZFSet.mem_sep.mp hγ
  replace hγ : Level (P S hβ) T E k s v γ := hγ
  obtain ⟨a, haN, haT, hae, hγa⟩ := hL.low γ hγN hγ1 i
  have hB := hcl.second [k, s, a] (.cons ⟨hkN, hkβ⟩ (.cons ⟨hsN, hs.mem_left⟩
    (.cons ⟨haN, haT⟩ .nil)))
  obtain ⟨w, hwG, hwN, hw⟩ := meets_submodel hm.elem.1 (hm.trans hB) hB
    (hF (R := Reach (P S hβ) E k s a))
    (fun u v huv ⟨r, hr, hrs, hvr, h⟩ ↦ ⟨r, hr, hrs, (lift_le hβ hkb huv).trans hvr, h⟩) hG hqG hq
    (by
      have hPm := (P S hβ).P_mem
      have hEm := hE.mem
      have hkV := csIter_mem_M S hk
      have hsV : s ∈ M.carrier := trans hPm hs.mem_left
      have haV : a ∈ M.carrier := trans hT haT
      have hled := definable_le (P S hβ)
      obtain ⟨w, hw, h, -⟩ := hG.meets_definable_denseBelow hvG (Q := Reach (P S hβ) E k s a)
        (by unfold Reach; zfdef [hled]) (fun u hu huv ↦ by
          obtain ⟨w, hw, hwk, hwu, h⟩ := hγ a haT hγa u (hpre.mp hu).1 (hpre.mp hu).2
            (lift_le hβ hkb huv)
          have hw' := hpre.mpr ⟨hw, hwk⟩
          exact ⟨w, hw', (hle hw' hu).mp hwu, h⟩)
      exact ⟨w, hw, h⟩)
  obtain ⟨r, hrN, hr⟩ := hm.pick (hcl.witness [k, s, a, w] (.cons ⟨hkN, hkβ⟩
    (.cons ⟨hsN, hs.mem_left⟩ (.cons ⟨haN, haT⟩
      (.cons ⟨hwN, (hpre.mp (hG.subset hwG)).1⟩ .nil))))) (by
      obtain ⟨r, hr, h⟩ := hw
      exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, h⟩⟩)
  obtain ⟨hrP, hrs, hwr, h⟩ := ZFSet.mem_sep.mp hr
  have hrk := res_mem (S := S) (hβ := hβ) hk hrP
  exact ⟨r, hrN, hrs, hG.upward hwG hrk ((hle (hG.subset hwG) hrk).mp hwr),
    hE.up _ _ _ (apply_mem_codomain hL.func (zfNat_mem_omega i)) h hae⟩

/-- Souslin trees are preserved at limit stages of proper countable support iterations. -/
theorem souslin_limit (hprop : CSIterAllProper M S) (hT : T ∈ M.carrier)
    (hTS : IsBinarySouslinTreeIn M.carrier T) (hne : β ≠ ∅) (hlim : ∀ k ∈ β, insert k k ∈ β)
    (h : ∀ k ∈ β, ∀ (hk : k ∈ insert κ κ) K (hK : IsGeneric (P S hk) K),
      IsBinarySouslinTreeIn (M.extend _ hK).carrier T)
    (hG : IsGeneric (P S hβ) G) : IsBinarySouslinTreeIn (M.extend _ hG).carrier T := by
  have h1 {k : ZFSet.{u}} (hk : k ∈ insert κ κ) K (hK : IsGeneric (P S hk) K) :
      aleph1In (M.extend _ hK).carrier = aleph1In M.carrier :=
    proper_preserves_aleph1 M _ (csIter_isProper_of_shelahIH S hk
      (csIter_shelah_extension S hprop hk)) hK
  refine souslin_of_bounded M hG hT hTS (h1 hβ G hG) fun p E hE hp ↦ ?_
  have hP := (P S hβ).P_mem
  have hEm := hE.mem
  have hpV : p ∈ M.carrier := trans hP hp
  have hle := definable_le (P S hβ)
  obtain ⟨C, hC, hnodes⟩ := exists_nodeList M hT hTS
  obtain ⟨C', hC', hcl⟩ := exists_souslinCode (Q := P S hβ) (csIter_mem_M S hβ) hT hEm
  obtain ⟨θ, N, hm, hN⟩ := exists_model (V := M.carrier) (xs := [(P S hβ).P, (P S hβ).le, p,
    TransitiveModel.powersetIn M.carrier (P S hβ).P, C, C']) (by
      simp [hP, hC, hC', hpV, (P S hβ).le_mem, powersetIn_mem hP])
  have hpN := hN p (by simp)
  obtain ⟨w, H⟩ := LabelFusion.Route.exists_route hprop hne hlim hm
    (hm.elem.2.2.1 (hN _ (by simp))) (hN (P S hβ).P (by simp)) (hN (P S hβ).le (by simp))
  obtain ⟨δ, e, hL⟩ := hnodes θ N hm (hN C (by simp))
  replace hcl := hcl θ N hm (hN C' (by simp))
  have he := hL.mem
  let J (i s : ZFSet.{u}) := (P S hβ).Le s p ∧
    ∀ n ∈ i, ∃ x ∈ T, ZFSet.pair n x ∈ e ∧ ZFSet.pair s x ∈ E
  have hJ : Definable2 M.carrier J := by unfold J; zfdef [hle]
  have hent (i : ℕ) : ZFSet.pair (zfNat i) (apply e (zfNat i)) ∈ e :=
    pair_apply_mem (isFunction_of_isFunc hL.func)
      ((dom_eq_of_isFunc hL.func).symm ▸ zfNat_mem_omega i)
  obtain ⟨q, hqp, hq⟩ := LabelFusion.exists_fusion H hJ (fun i K hK q hqK hq s hsN hsP hsK hJs ↦ by
    obtain ⟨hsp, hold⟩ := hJs
    obtain ⟨r, hrN, hrs, hrK, hr⟩ := next_node (H.sub i) hT hE hm hcl hL (H.info i).1
      (H.info i).2 hsN hsp hK hsK (h _ (H.info i).2 _ K hK) (h1 _ K hK) hqK hq i
    refine ⟨r, hrN, hrs, hrK, hrs.trans hsp, fun n hn ↦ ?_⟩
    rcases ZFSet.mem_insert_iff.mp hn with rfl | hn
    · exact ⟨_, (hE.sub _ _ hr).2, hent i, hr⟩
    · obtain ⟨x, hx, hnx, hsx⟩ := hold n hn
      exact ⟨x, hx, hnx, hE.down _ _ _ hsx hrs⟩) hp hpN
    ⟨.refl hp, fun n hn ↦ (ZFSet.notMem_empty n hn).elim⟩
  refine ⟨q, hqp, δ, hL.level, hL.bounded hE fun i s hs ↦ ?_⟩
  obtain ⟨u, hus, r, -, hur, hJr⟩ := hq (i+1) s hs
  obtain ⟨x, -, hx, hrx⟩ := hJr.2 _ (ZFSet.mem_insert (zfNat i) (zfNat i))
  obtain rfl := apply_eq_of_mem (isFunction_of_isFunc hL.func) hx
  exact ⟨u, hus, hE.down _ _ _ hrx hur⟩

theorem souslin_zero (hprop : CSIterAllProper M S) (hT : T ∈ M.carrier)
    (hTS : IsBinarySouslinTreeIn M.carrier T) {h : ∅ ∈ insert κ κ}
    (hG : IsGeneric (P S h) G) : IsBinarySouslinTreeIn (M.extend _ hG).carrier T := by
  refine souslin_of_bounded M hG hT hTS (proper_preserves_aleph1 M _ (csIter_isProper_of_shelahIH S
    h (csIter_shelah_extension S hprop h)) hG) fun p E hE hp ↦ ?_
  have hEm := hE.mem
  have hpV : p ∈ M.carrier := trans (P S h).P_mem hp
  obtain ⟨γ, hγ, hb⟩ := hTS.exists_level hT (P := fun x ↦ ZFSet.pair p x ∈ E) (by zfdef)
    (fun y _ z hz hyz h ↦ hE.up _ _ _ hz h hyz) (fun x hx ↦ by
      obtain ⟨t, ht, y, hy, hxy, h⟩ := hE.dense p (.refl hp) x hx
      have : t = p := (stage_zero ht.mem_left).trans (stage_zero hp).symm
      exact ⟨y, hy, hxy, this ▸ h⟩)
  refine ⟨p, .refl hp, γ, hγ, fun x hx hγx s hs ↦ ?_⟩
  exact ⟨s, .refl hs.mem_left, hE.down _ _ _ (hb x hx hγx) hs⟩

/-- **Souslin trees in iterations.** Countable support iterations of finitely decisive posets
preserve Souslin trees. -/
theorem souslin_iteration
    (hS : ∀ γ (hγ : γ ∈ κ) K (hK : IsGeneric (P S (ZFSet.mem_insert_of_mem κ hγ)) K),
      FinitelyDecisive (M.extend _ hK).carrier ((csIterStageQ M S hγ).eval hK))
    (hT : T ∈ M.carrier) (hTS : IsBinarySouslinTreeIn M.carrier T) :
    ∀ β (hβ : β ∈ insert κ κ) G (hG : IsGeneric (P S hβ) G),
      IsBinarySouslinTreeIn (M.extend _ hG).carrier T := by
  have hprop : CSIterAllProper M S := fun γ hγ K hK ↦ (hS γ hγ K hK).isProper
  refine stage_induction (fun _ _ hG ↦ souslin_zero hprop hT hTS hG) (fun γ hγ h ih J hJ ↦ ?_)
    (fun β hβ hne hl ih G hG ↦ souslin_limit hprop hT hTS hne hl
      (fun k hk hk' ↦ ih k hk hk') hG) S
  obtain ⟨K, hK, H, hH, he⟩ := exists_split hγ h hJ
  have hs := (hS γ hγ K hK).souslin (M.extend _ hK)
    (subset_genericExtension _ hK.one_mem hT) (ih K hK) hH
  revert hs
  generalize M.extend _ hJ = A at he ⊢
  generalize (M.extend _ hK).extend _ hH = B at he ⊢
  obtain ⟨A, hA, hA'⟩ := A
  obtain ⟨B, hB, hB'⟩ := B
  obtain rfl : A = B := he
  exact id

end TopologyByExample.Forcing.PartitionForcing
