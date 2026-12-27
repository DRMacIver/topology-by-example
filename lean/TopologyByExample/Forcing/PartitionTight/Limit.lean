/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Model.Elements
public import TopologyByExample.Forcing.PartitionTight.Extension
public import TopologyByExample.Forcing.PartitionTight.Refinement
import TopologyByExample.Forcing.Iteration.LabelledFusion.Limit
import TopologyByExample.Forcing.PartitionForcing.Iterate
import TopologyByExample.Forcing.ProperModels.TraceReflect

/-!
# Limit stages for lines

The extension property of master conditions for lines passes to limit stages by a labelled fusion.
Every table in the submodel is joined at some step, and the tables of the labels are refined from
step to step, so the union of the prefixes forces that all their trees meet the line.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

universe u

namespace TopologyByExample.Forcing.PartitionTight

open TransitiveModel PPointLimit PPointLimit.Setup CreatureQSet Encodable PartitionForcing
open ProperIteration (prod_mem_submodel)
open RandomGuess (Rules StageSequence)

variable {M : CTM.{u}} {κ β k p q r s v x T C Ω B X O 𝒯 t e W i : ZFSet.{u}} {S : CSIterSpec M κ}
  {hβ : β ∈ insert κ κ} {hk : k ∈ insert κ κ} {θ N : ZFSet.{u}} {ℓ : Line.{u}} {w w' w₀ : Node}
  {G : Set ZFSet.{u}}

/-! ### The table of all pairs -/

/-- The table of all pairs. -/
noncomputable def allTable (S : CSIterSpec M κ) (hβ : β ∈ insert κ κ) : ZFSet.{u} :=
  ZFSet.prod (P S hβ).P ZFSet.omega

/-- The table of all pairs is positive. -/
theorem posTable_allTable :
    PosTable C Ω (P S hβ).P (P S hβ).le (allTable S hβ) s w :=
  posTable_full (P S hβ).le_refl fun _ h ↦ h

/-- The table of all pairs belongs to the submodel. -/
theorem allTable_mem (E : Ctx S hβ C Ω θ N) : allTable S hβ ∈ N :=
  prod_mem_submodel E.arith.model E.carrier E.arith.omega

/-- The table of all pairs is one of the full tables in the submodel. -/
theorem allTable_tabs (E : Ctx S hβ C Ω θ N) : allTable S hβ ∈ tabs S hβ C Ω N :=
  ZFSet.mem_sep.mpr ⟨allTable_mem E, posTable_allTable, fun r hr ↦
    ⟨r, (P S hβ).le_refl r hr, ZFSet.pair_mem_prod.mpr ⟨hr, nd_mem_omega _⟩⟩⟩

/-- The tree of all nodes meets the line above some node. -/
private theorem exists_meets_univ_of_forall_generic (E : Ctx S hk C Ω θ N)
    (hq : IsNGenericIn M.carrier (P S hk) N q)
    (hF : ∀ K, IsGeneric (P S hk) K → q ∈ K →
      Fast C Ω ℓ (reals (genericSubmodel (P S hk) N K))) : ∃ w, Meets C ℓ Set.univ w := by
  obtain ⟨K, hK, hqK⟩ := exists_generic M (P S hk) hq.1
  have hA := (E.extend hK hq hqK).arithClosed
  obtain ⟨w, -, h⟩ := hF K hK hqK Set.univ
    (ar_iff.mp ((show Ar _ (fun w : Node ↦ w = w) by arith hA).of_iff fun _ ↦ by simp))
    ⟨trivial, fun _ _ _ _ ↦ trivial, fun _ _ _ b _ m ↦ by
      obtain ⟨x, hx⟩ := exists_good C b m
      exact ⟨x, hx, trivial⟩⟩
  exact ⟨w, h⟩

/-- There is a node such that the tree of the table of all pairs meets the line above it. -/
theorem exists_meetP_allTable (E : Ctx S hβ C Ω θ N) (hk : k ∈ insert κ κ) (hkb : k ⊆ β)
    (hkN : k ∈ N) (hq : IsNGenericIn M.carrier (P S hk) N q)
    (hF : ∀ K, IsGeneric (P S hk) K → q ∈ K →
      Fast C Ω ℓ (reals (genericSubmodel (P S hk) N K))) :
    ∃ w, ∀ s ∈ (P S hβ).P, MeetP S hβ (lineRel C ℓ) k (allTable S hβ) s (nd w) (restrict s k) := by
  obtain ⟨w₁, hw₁⟩ :=
    exists_meets_univ_of_forall_generic (E.stage hk hkb hkN) hq hF
  refine ⟨w₁, fun s hs ↦ meetP_of_forall hkb (res_mem hk hs) fun K _ hsK l ↦ ?_⟩
  obtain ⟨w, -, h⟩ := hw₁ l
  exact ⟨w, ⟨s, mem_quot.mpr ⟨hs, hsK⟩, (P S hβ).le_refl s hs,
    ZFSet.pair_mem_prod.mpr ⟨hs, nd_mem_omega w⟩⟩, h⟩

/-! ### The rules of the fusion -/

/-- The condition `t` forces, at the stage with number `i`, that the tree of the label `x` meets the
line. -/
def Supports (S : CSIterSpec M κ) (hβ : β ∈ insert κ κ) (O N W i x t : ZFSet.{u}) : Prop :=
  ∃ k ∈ β, ZFSet.pair i k ∈ W ∧ ∃ s ∈ (P S hβ).P, ∃ T ∈ N, ∃ w ∈ ZFSet.omega.{u},
    x = ZFSet.pair s (ZFSet.pair T w) ∧ MeetP S hβ O k T s w t

/-- The condition `q` forces, at the stage with number `i`, that the trees of all tables in `𝒯` meet
the line. -/
def FastAt (S : CSIterSpec M κ) (hβ : β ∈ insert κ κ) (O 𝒯 W i q : ZFSet.{u}) : Prop :=
  ∃ k ∈ β, ZFSet.pair i k ∈ W ∧ FastP S hβ O 𝒯 k q

/-- The label `x'` refines the label `x` and fulfils the task with number `i`. -/
def Refines (S : CSIterSpec M κ) (hβ : β ∈ insert κ κ) (O N e i x' x : ZFSet.{u}) : Prop :=
  ∃ t ∈ N, ZFSet.pair i t ∈ e ∧ Fulfils S hβ O N t x' x

theorem supports_iff (Q : StageSequence S hβ θ N W) {i : ℕ} (hs : s ∈ (P S hβ).P) (hT : T ∈ N) :
    Supports S hβ O N W (zfNat i) (lab s T w) t ↔ MeetP S hβ O (stage W i) T s (nd w) t := by
  constructor
  · rintro ⟨k, -, hk, s', -, T', -, w', -, he, h⟩
    obtain ⟨rfl, he'⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
    obtain rfl : stage W i = k := apply_eq_of_mem (isFunction_of_isFunc Q.func) hk
    exact h
  · exact fun h ↦ ⟨_, (Q.info i).2, Q.entry i, s, hs, T, hT, _, nd_mem_omega w, rfl, h⟩

theorem fastAt_iff (Q : StageSequence S hβ θ N W) {i : ℕ} :
    FastAt S hβ O 𝒯 W (zfNat i) q ↔ FastP S hβ O 𝒯 (stage W i) q := by
  constructor
  · rintro ⟨k, -, hk, h⟩
    obtain rfl : stage W i = k := apply_eq_of_mem (isFunction_of_isFunc Q.func) hk
    exact h
  · exact fun h ↦ ⟨_, (Q.info i).2, Q.entry i, h⟩

/-- **The rules of the labelled fusion** hold for labels with tables. -/
theorem rules (E : Ctx S hβ C Ω θ N) (hB : B ∈ N) (hX : X ∈ N) (hℓ : IsLine M.carrier C Ω B N ℓ)
    (Q : StageSequence S hβ θ N W) (he : e ∈ M.carrier)
    (hen : IsSurjection ZFSet.omega (tasks S hβ C Ω N) e)
    (ih : ∀ l (hl : l ∈ insert κ κ), l ∈ β → ExtendsAt S C Ω B X hl) :
    Rules S hβ θ N W (labs S hβ C Ω N) (FastAt S hβ (lineRel C ℓ) (tabs S hβ C Ω N) W)
      (Supports S hβ (lineRel C ℓ) N W) (Supports S hβ (lineRel C ℓ) N W)
      (Refines S hβ (lineRel C ℓ) N e) := by
  have hO : lineRel C ℓ ∈ M.carrier := lineRel_mem hℓ.arith
  have hN := E.arith.model.elem.1
  have hP := (P S hβ).P_mem
  have hle := definable_le (P S hβ)
  have hβM := csIter_mem_M S hβ
  have hW := Q.mem
  have htab := E.tabs_mem
  have hlong : longRel ∈ M.carrier := longRel_mem
  have hsup : Definable3 M.carrier (Supports S hβ (lineRel C ℓ) N W) := by
    unfold Supports MeetP Wit
    zfdef [hle]
  have hmono {i x t t' : ZFSet.{u}} (h : Supports S hβ (lineRel C ℓ) N W i x t)
      (ht : (P S hβ).Le t' t) : Supports S hβ (lineRel C ℓ) N W i x t' := by
    obtain ⟨k, h1, h2, s, h3, T, h4, w, h5, h6, h7⟩ := h
    exact ⟨k, h1, h2, s, h3, T, h4, w, h5, h6, h7.mono ht⟩
  refine
    { Q with
      labels := E.labs_mem, labels_sub := ZFSet.sep_subset, label := fun x hx ↦ ?_
      goodDef := by unfold FastAt FastP MeetP Wit; zfdef [hle]
      supDef := hsup, preDef := hsup
      refDef := by
        have h := definable_fulfils (S := S) (hβ := hβ) hN hO
        unfold Refines
        zfdef [h]
      preMono := hmono, supMono := hmono
      mixed := fun i hi q hq h ↦ ?_, refine_ := ?_, extend := ?_ }
  · obtain ⟨s, T, w, rfl⟩ := Ctx.exists_lab hx
    obtain ⟨hs, hsN, hT, -⟩ := E.mem_labs.mp hx
    exact ⟨s, hs, hsN, _, pair_mem (E.trans hT) (zfNat_mem _), rfl⟩
  · refine (fastAt_iff Q).mpr ((fastP_iff (Q.sub i) hq).mpr fun T hT v hv ↦ ?_)
    obtain ⟨v', e, h1, h2, h3⟩ := h v hv
    obtain ⟨u, hu, h⟩ := (fastP_iff (Q.sub i) h2.mem_right).mp ((fastAt_iff Q).mp h3) T hT v' h2
    exact ⟨u, hu.trans h1, h⟩
  · intro i hi q s y a hq hG hx haq has hsu
    obtain ⟨s, T, w, hl⟩ := Ctx.exists_lab hx
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hl
    obtain ⟨hsP, -, hT, -⟩ := E.mem_labs.mp hx
    have ht : apply e (zfNat i) ∈ tasks S hβ C Ω N :=
      apply_mem_codomain hen.1 (zfNat_mem_omega i)
    obtain ⟨a', h1, s', T', w', h2, h3, h4, h5, h6⟩ := exists_finer E hℓ hi (Q.sub i)
      (Q.info i).1 hq ((fastAt_iff Q).mp hG) ht hx haq has ((supports_iff Q hsP hT).mp hsu)
    obtain ⟨hsP', -, hT', -⟩ := E.mem_labs.mp h2
    exact ⟨a', s', _, h1, h2, h5, h3, (supports_iff Q hsP' hT').mpr h4, _,
      (ZFSet.mem_sep.mp ht).1, pair_apply_mem (isFunction_of_isFunc hen.1)
        ((dom_eq_of_isFunc hen.1).symm ▸ zfNat_mem_omega i), h6⟩
  · intro i hi hi' q s y a hq hG hx _
    obtain ⟨s, T, w, hl⟩ := Ctx.exists_lab hx
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hl
    obtain ⟨hsP, hsN, hT, hpos⟩ := E.mem_labs.mp hx
    obtain ⟨r, hr, h1, h2⟩ := exists_label_master (ih _ hi' (Q.info (i + 1)).2) E hB hX hℓ
      (Q.grow i) (Q.sub (i + 1)) (Q.info i).1 (Q.info (i + 1)).1 hq
      (fun K hK hqK ↦ E.fast hi (Q.sub i) (Q.info i).1 hO hq ((fastAt_iff Q).mp hG) hK hqK)
      hsN hsP hT hpos
    exact ⟨r, hr, (fastAt_iff Q).mpr h1, fun v _ hvr hvs hv ↦
      (supports_iff Q hsP hT).mpr (h2 v hvr hvs ((supports_iff Q hsP hT).mp hv))⟩

/-! ### The labels along a generic set -/

/-- The labels along a generic set. -/
structure Thread (S : CSIterSpec M κ) (hβ : β ∈ insert κ κ) (C Ω N : ZFSet.{u})
    (ℓ : Line.{u}) (e : ZFSet.{u}) (G : Set ZFSet.{u}) (x : ℕ → ZFSet.{u}) : Prop where
  isLab : ∀ i, x i ∈ labs S hβ C Ω N
  mem : ∀ i s T w, x i = lab s T w → s ∈ G
  link : ∀ i, Fulfils S hβ (lineRel C ℓ) N (apply e (zfNat i)) (x (i + 1)) (x i)

namespace Thread

variable {x : ℕ → ZFSet.{u}} (L : Thread S hβ C Ω N ℓ e G x)

include L

/-- Later tables are finer. -/
theorem finer {i j : ℕ} (hij : i ≤ j) : ∀ s T w s' T' w', x i = lab s T w →
    x j = lab s' T' w' → (s ∈ (P S hβ).P → (P S hβ).Le s' s) ∧
      Finer S hβ (lineRel C ℓ) T' (nd w') T (nd w) := by
  induction hij with
  | refl =>
    intro s T w s' T' w' h h'
    obtain ⟨rfl, rfl, rfl⟩ := lab_inj (h.symm.trans h')
    refine ⟨(P S hβ).le_refl s, fun r _ u hu h1 h2 ↦ ⟨u, hu, h1, h2, ?_⟩⟩
    obtain ⟨u, rfl⟩ := exists_node.mp ⟨u, hu, rfl⟩
    exact mem_nodeRel.mpr le_rfl
  | @step j _ ih =>
    intro s T w s' T' w' h h'
    obtain ⟨_, _, _, s₁, T₁, w₁, s₂, T₂, w₂, -, h1, h2, h3, -, -, -, h4, -⟩ := (L.link j).unpack
    obtain ⟨rfl, rfl, rfl⟩ := lab_inj (h'.symm.trans h2)
    obtain ⟨h5, h6⟩ := ih s T w s₁ T₁ w₁ h h1
    refine ⟨fun hs ↦ h3.trans (h5 hs), fun r hr u hu h7 h8 ↦ ?_⟩
    obtain ⟨v, hv, h9, h10, h11⟩ := h4 r hr u hu h7 h8
    obtain ⟨v', hv', h12, h13, h14⟩ := h6 r hr v hv h9 h10
    obtain ⟨u, rfl⟩ := exists_node.mp ⟨u, hu, rfl⟩
    obtain ⟨v, rfl⟩ := exists_node.mp ⟨v, hv, rfl⟩
    obtain ⟨v', rfl⟩ := exists_node.mp ⟨v', hv', rfl⟩
    exact ⟨_, hv', h12, h13, mem_nodeRel.mpr
      ((mem_nodeRel.mp h11).trans (mem_nodeRel.mp h14))⟩

/-- Tasks with long nodes occur arbitrarily late. -/
theorem long (E : Ctx S hβ C Ω θ N)
    (hen : IsSurjection ZFSet.omega (tasks S hβ C Ω N) e) (i l : ℕ) :
    ∃ j ≥ i, ∃ s T w, x (j + 1) = lab s T w ∧ l ≤ w.length ∧ ZFSet.pair s (nd w) ∈ T := by
  have key (i : ℕ) : ∀ l, ∃ j ≥ i, ∃ U D, ∃ y : Node, apply e (zfNat j) =
      ZFSet.pair U (ZFSet.pair D (nd y)) ∧ l ≤ y.length := by
    induction i with
    | zero =>
      intro l
      have hm := E.arith.model
      have ht : ZFSet.pair (allTable S hβ) (ZFSet.pair (P S hβ).P (nd (List.replicate l 0))) ∈
          tasks S hβ C Ω N := by
        refine ZFSet.mem_sep.mpr ⟨elemSubmodel_pair_mem hm.mem hm.regular hm.omega hm.elem.2.2
          (allTable_mem E) (elemSubmodel_pair_mem hm.mem hm.regular hm.omega hm.elem.2.2
            E.carrier (E.arith.nat _)), _, allTable_tabs E, _, E.carrier, _,
              nd_mem_omega _, rfl, fun r hr ↦ ⟨r, hr, (P S hβ).le_refl r hr, hr⟩⟩
      obtain ⟨n, hn, hnt⟩ := hen.2 _ ht
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hn
      exact ⟨j, Nat.zero_le _, _, _, _, apply_eq_of_mem (isFunction_of_isFunc hen.1) hnt,
        by simp⟩
    | succ i ih =>
      intro l
      obtain ⟨_, _, y, _, _, _, _, _, _, h1, -⟩ := (L.link i).unpack
      obtain ⟨j, hj, U, D, y', h2, h3⟩ := ih (l + y.length + 1)
      refine ⟨j, ?_, U, D, y', h2, by omega⟩
      rcases hj.eq_or_lt with rfl | hj
      · obtain rfl := nd_injective (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp (h1.symm.trans h2)).2).2
        omega
      · exact hj
  obtain ⟨j, hj, U, D, y, h1, h2⟩ := key i l
  obtain ⟨_, _, y', _, _, _, s, T, w, h3, -, h4, -, -, h5, h6, -⟩ := (L.link j).unpack
  obtain rfl := nd_injective (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp (h1.symm.trans h3)).2).2
  exact ⟨j, hj, s, T, w, h4, h2.trans h5, h6⟩

/-- If a table is coarser than the table of a label, then its tree meets the line. -/
theorem meets (E : Ctx S hβ C Ω θ N)
    (hen : IsSurjection ZFSet.omega (tasks S hβ C Ω N) e) {i : ℕ}
    {s₁ T₁ U : ZFSet.{u}} {w₁ v : Node} (hx : x i = lab s₁ T₁ w₁)
    (hfin : Finer S hβ (lineRel C ℓ) T₁ (nd w₁) U (nd v)) (hs : (P S hβ).Le s₁ s) :
    Meets C ℓ (treeAt (quot S hβ β G) (P S hβ).le U s) v := by
  intro l
  obtain ⟨j, hj, s', T', w', h1, h2, h3⟩ := L.long E hen i l
  obtain ⟨h4, h5⟩ := L.finer (Nat.le_succ_of_le hj) _ _ _ _ _ _ hx h1
  have h6 := h4 hs.mem_left
  have hs' := L.mem _ _ _ _ h1
  obtain ⟨u, hu, h7, h8, h9⟩ := h5 s' h6.mem_left _ (nd_mem_omega w') h3
    (mem_nodeRel.mpr ⟨List.prefix_rfl, fun j x hj hx ↦ by
      have := (List.getElem?_eq_some_iff.mp hx).1
      omega⟩)
  obtain ⟨u', hu', h10, h11, h12⟩ := hfin s' h6.mem_left u hu h7 h8
  obtain ⟨u, rfl⟩ := exists_node.mp ⟨u, hu, rfl⟩
  obtain ⟨u', rfl⟩ := exists_node.mp ⟨u', hu', rfl⟩
  exact ⟨u', ⟨s', mem_quot.mpr ⟨h6.mem_left, (res_self h6.mem_left).symm ▸ hs'⟩, h6.trans hs, h10⟩,
    (mem_nodeRel.mp h11).1, h2.trans ((mem_nodeRel.mp h9).trans (mem_nodeRel.mp h12)),
    (mem_nodeRel.mp h11).2⟩

/-- For each task there is a label which fulfils it. -/
theorem task (E : Ctx S hβ C Ω θ N)
    (hen : IsSurjection ZFSet.omega (tasks S hβ C Ω N) e) {U D : ZFSet.{u}}
    (hU : U ∈ tabs S hβ C Ω N) (hD : D ∈ N)
    (hd : ∀ r ∈ (P S hβ).P, ∃ r' ∈ (P S hβ).P, (P S hβ).Le r' r ∧ r' ∈ D) :
    ∃ i s T w, x i = lab s T w ∧ s ∈ D ∧
      ∃ v : Node, Finer S hβ (lineRel C ℓ) T (nd w) U (nd v) := by
  have hm := E.arith.model
  have ht : ZFSet.pair U (ZFSet.pair D (nd [])) ∈ tasks S hβ C Ω N :=
    ZFSet.mem_sep.mpr ⟨elemSubmodel_pair_mem hm.mem hm.regular hm.omega hm.elem.2.2
      (ZFSet.mem_sep.mp hU).1 (elemSubmodel_pair_mem hm.mem hm.regular hm.omega hm.elem.2.2
        hD (E.arith.nat _)), U, hU, D, hD, _, nd_mem_omega _, rfl, hd⟩
  obtain ⟨n, hn, hnt⟩ := hen.2 _ ht
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨U', D', y, _, _, _, s, T, w, h1, -, h2, -, h3, -, -, -, v, h4⟩ := (L.link j).unpack
  rw [apply_eq_of_mem (isFunction_of_isFunc hen.1) hnt] at h1
  obtain ⟨rfl, h5⟩ := ZFSet.pair_inj.mp h1
  obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp h5
  exact ⟨j + 1, s, T, w, h2, h3, v, h4⟩

end Thread

/-- The set of tasks belongs to the model. -/
theorem tasks_mem (E : Ctx S hβ C Ω θ N) : tasks S hβ C Ω N ∈ M.carrier := by
  have hN := E.arith.model.elem.1
  have hP := (P S hβ).P_mem
  have hL := definable_le (P S hβ)
  have ht := E.tabs_mem
  exact sep_mem_of_definable (by zfdef [hL]) hN

/-- **The limit step**, including the empty iteration. -/
public theorem extendsAt_limit (hlim : ∀ γ ∈ β, insert γ γ ∈ β)
    (ih : ∀ l (hl : l ∈ insert κ κ), l ∈ β → ExtendsAt S C Ω B X hl) :
    ExtendsAt S C Ω B X hβ := by
  intro θ N ℓ k q p T w₀ hk E hB hX hℓ hkb hkN hq hF hp hpP hT hpos
  have hm := E.arith.model
  have hO : lineRel C ℓ ∈ M.carrier := lineRel_mem hℓ.arith
  rcases (csIter_isOrdinal S hk).mem_trichotomous (csIter_isOrdinal S hβ) with hlt | rfl | hgt
  · obtain ⟨W, Q, rfl⟩ := StageSequence.exists_start S hβ hm hlim hlt hkN
    have ht : ZFSet.pair (allTable S hβ) (ZFSet.pair (P S hβ).P (nd [])) ∈ tasks S hβ C Ω N :=
      ZFSet.mem_sep.mpr ⟨elemSubmodel_pair_mem hm.mem hm.regular hm.omega hm.elem.2.2
        (allTable_mem E) (elemSubmodel_pair_mem hm.mem hm.regular hm.omega hm.elem.2.2
          E.carrier (E.arith.nat _)), _, allTable_tabs E, _, E.carrier, _,
            nd_mem_omega _, rfl, fun r hr ↦ ⟨r, hr, (P S hβ).le_refl r hr, hr⟩⟩
    obtain ⟨e, he, hen⟩ := hasSurjectionIn_of_hasInjectionIn (tasks_mem E) omega_mem ht
      (isCountableIn_of_subset (tasks_mem E) hm.elem.1 (fun _ h ↦ (ZFSet.mem_sep.mp h).1)
        hm.elem.2.1)
    obtain ⟨w₁, hw₁⟩ := exists_meetP_allTable E hk hkb hkN hq hF
    have h1 : (P S hβ).one ∈ (P S hβ).P := (P S hβ).one_mem_P
    have h1N : (P S hβ).one ∈ N :=
      elemSubmodel_empty_mem hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, hkN⟩
    have h0 : (P S hβ).one = restrict (P S hβ).one (stage W 0) := by
      change (∅ : ZFSet.{u}) = restrict ∅ (stage W 0)
      ext
      simp [mem_restrict]
    have hall {s} (hs : s ∈ (P S hβ).P) (hsN : s ∈ N) :
        lab s (allTable S hβ) w₁ ∈ labs S hβ C Ω N :=
      E.mem_labs.mpr ⟨hs, hsN, allTable_mem E, posTable_allTable⟩
    obtain ⟨r, hrP, hres, hbelow, hr⟩ := (rules E hB hX hℓ Q he hen ih).exists_fusion hq
      ((fastAt_iff Q).mpr (E.fastP hk hkb hkN hO hq hF))
      (E.mem_labs.mpr ⟨hpP, hp, hT, hpos⟩) (hall hpP hp) (hall h1 h1N)
      (fun t ht ↦ (supports_iff Q hpP (allTable_mem E)).mpr ((hw₁ p hpP).mono ht))
      (fun t ht ↦ (supports_iff Q h1 (allTable_mem E)).mpr ((hw₁ _ h1).mono (h0 ▸
        (P S hβ).le_one t ((prefix_iff hk hkb).mp ht).1)))
    have hthread {G} (hG : IsGeneric (P S hβ) G) (hrG : r ∈ G) :
        ∃ x : ℕ → ZFSet.{u}, Thread S hβ C Ω N ℓ e G x ∧
          ∀ a ∈ G, (P S hk).Le a (restrict p (stage W 0)) →
            MeetP S hβ (lineRel C ℓ) (stage W 0) T p (nd w₀) a → x 0 = lab p T w₀ := by
      obtain ⟨x, h1, h2, h3, -, h4⟩ := hr G hG hrG
      refine ⟨x, ⟨h1, fun i s T w h ↦ h2 i s _ h, fun i ↦ ?_⟩, fun a ha hap h ↦
        h4 a ha hap ((supports_iff Q hpP hT).mpr h)⟩
      obtain ⟨t, -, ht, h⟩ := h3 i
      rwa [apply_eq_of_mem (isFunction_of_isFunc hen.1) ht]
    -- The condition is generic over the submodel.
    have hgen : IsNGenericIn M.carrier (P S hβ) N r := by
      refine ⟨hrP, fun D hd _ hden v hv ↦ ?_⟩
      obtain ⟨G, hG, hvG⟩ := exists_generic M (P S hβ) hv.mem_left
      obtain ⟨x, hx, -⟩ := hthread hG (hG.upward hvG hrP hv)
      obtain ⟨i, s, T, w, h1, h2, -⟩ := hx.task E hen (allTable_tabs E) hd fun r hr ↦ by
        obtain ⟨a, ha, har⟩ := hden r hr
        exact ⟨a, har.mem_left, har, ha⟩
      obtain ⟨-, hsN, -, -⟩ := E.mem_labs.mp (h1 ▸ hx.isLab i)
      obtain ⟨u, hu, huv, hus⟩ := hG.directed hvG (hx.mem i s T w h1)
      exact ⟨s, ZFSet.mem_inter.mpr ⟨h2, hsN⟩, u, hG.subset hu, huv, hus⟩
    -- It forces that the trees of all tables in the submodel meet the line.
    have hfast : FastP S hβ (lineRel C ℓ) (tabs S hβ C Ω N) β r := by
      refine (fastP_iff (hk := hβ) (fun _ h ↦ h) hrP).mpr fun U hU v hv ↦ ?_
      obtain ⟨G, hG, hvG⟩ := exists_generic M (P S hβ) hv.mem_left
      obtain ⟨x, hx, -⟩ := hthread hG (hG.upward hvG hrP hv)
      obtain ⟨i, s, T, w, h1, -, w', h2⟩ := hx.task E hen hU E.carrier fun r hr ↦
        ⟨r, hr, (P S hβ).le_refl r hr, hr⟩
      have hs := hG.subset (hx.mem i s T w h1)
      have h3 := hx.meets E hen h1 h2 ((P S hβ).le_one s hs)
      obtain ⟨u, -, hu, h⟩ := exists_meetP (hk := hβ) (fun _ h ↦ h) hO
        (E.trans (ZFSet.mem_sep.mp hU).1) (P S hβ).one_mem_P hG h3 hvG
      exact ⟨u, hu, w', h⟩
    refine ⟨r, ⟨hres, hgen, fun v _ hvr hvp ↦ hbelow v hvr (proj_le hk hvp (res_mem hk hpP))⟩,
      fun G hG hrG ↦ ⟨E.fast hβ (fun _ h ↦ h) (csIter_reflect_ord S hm.mem hm.regular hm.omega
        hm.elem hβ E.carrier) hO hgen hfast hG hrG, fun hpG hmeet ↦ ?_⟩⟩
    -- The first label is the given one if its tree meets the line at the first stage.
    obtain ⟨x, hx, hfirst⟩ := hthread hG hrG
    have hpK : restrict p (stage W 0) ∈ {p | p ∈ (P S hk).P ∧ p ∈ G} := by
      have h := csIter_le_restrict_self S hk hβ hkb hpP
      exact ⟨res_mem hk hpP, hG.upward hpG h.mem_right h⟩
    rw [← quot_restrict hk] at hmeet
    obtain ⟨a, ha, hap, h⟩ := exists_meetP hkb hO (E.trans hT) hpP
      (csIter_generic_restrict S hk hβ hkb hG) hmeet hpK
    have h0 := hfirst a ha.2 hap h
    exact hx.meets E hen h0 (hx.finer le_rfl _ _ _ _ _ _ h0 h0).2 ((P S hβ).le_refl p hpP)
  · refine ⟨q, ⟨res_self hq.1, hq, fun v _ _ hv ↦ ?_⟩, fun G hG hqG ↦ ⟨hF G hG hqG, fun _ h ↦ h⟩⟩
    rwa [res_self hpP] at hv
  · exact (ZFSet.mem_irrefl β (hkb hgt)).elim

/-- For an iteration of limit length it suffices to prove the successor step. -/
public theorem extendsAt_of_succ (S : CSIterSpec M κ) (hlim : ∀ γ ∈ κ, insert γ γ ∈ κ)
    (hsucc : ∀ γ (hγ : γ ∈ κ), ExtendsAt S C Ω B X (ZFSet.mem_insert_of_mem _ hγ) →
      ExtendsAt S C Ω B X (ZFSet.mem_insert_of_mem _ (hlim γ hγ))) {α : ZFSet.{u}}
    (hα : α ∈ insert κ κ) : ExtendsAt S C Ω B X hα :=
  stage_induction (C := fun _ h ↦ ExtendsAt S C Ω B X h)
    (fun _ ↦ extendsAt_limit (fun _ h ↦ (ZFSet.notMem_empty _ h).elim)
      fun _ _ h ↦ (ZFSet.notMem_empty _ h).elim) (fun γ hγ _ ↦ hsucc γ hγ)
    (fun _ _ _ hl ih ↦ extendsAt_limit hl fun k hk hd ↦ ih k hd hk) S α hα

end TopologyByExample.Forcing.PartitionTight
