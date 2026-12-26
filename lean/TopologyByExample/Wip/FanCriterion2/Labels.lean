/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FanCriterion2.Good
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Labels of the fusion along the guide

A label of the fusion at a limit stage consists of a condition of the submodel, a table and two
interpretations of the table at earlier stages. We define the relations between labels by formulas
and describe them by tables and interpretations.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.FanIteration

open TransitiveModel PartitionForcing PPointLimit PPointLimit.Setup PartitionTight
open RandomGuess (Table Proj Has TableR tableR_iff AtS atS_stage)
open PartitionPromise (Widths Guide)

variable {b v : ℕ → ZFSet.{u}} {A B Bd C D D' E E' F F' K N O J J' W Y c e q s s' t w x κ β θ :
  ZFSet.{u}}

/-- A label consists of a condition `s`, a set `J` of small pairs, a table `D` and two
interpretations of the table. -/
noncomputable def lab (s J D F E : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pair s (ZFSet.pair J (ZFSet.pair D (ZFSet.pair F E)))

/-- The components of a label are determined by the label. -/
theorem lab_inj : lab s J D F E = lab s' J' D' F' E' ↔
    s = s' ∧ J = J' ∧ D = D' ∧ F = F' ∧ E = E' := by
  simp only [lab, ZFSet.pair_inj]

/-- Being an interpretation, for posets given by their carriers and orders. -/
def ReadsR (T B PP L PP' L' k E D s r : ZFSet.{u}) : Prop :=
  ∀ u ∈ T, ∀ s' ∈ PP, ZFSet.pair s' s ∈ L → ∃ r' ∈ PP', ZFSet.pair r' r ∈ L' ∧
    ZFSet.pair (restrict r' k) s' ∈ L ∧ ∀ t ∈ T, t ⊆ u → ∃ X ∈ B,
      ZFSet.pair (restrict r' k) (ZFSet.pair t X) ∈ E ∧ ZFSet.pair r' (ZFSet.pair t X) ∈ D

section Relations

variable {M : CTM.{u}} (S : CSIterSpec M κ) (hβ : β ∈ insert κ κ) (T B O Y Bd N w e : ZFSet.{u})

/-- The values of `E` along the guide are covered below `t`. -/
def FreeV (E t : ZFSet.{u}) : Prop := ∀ u ∈ (P S hβ).P, (P S hβ).Le u t → ∀ x ∈ Bd,
  ZFSet.pair u x ∉ E

/-- The condition `t` supports the label at the stage `i`. -/
def Sup (i x t : ZFSet.{u}) : Prop :=
  ∃ s ∈ M.carrier, ∃ J ∈ M.carrier, ∃ D ∈ M.carrier, ∃ F ∈ M.carrier, ∃ E ∈ M.carrier,
    x = lab s J D F E ∧ (∃ k ∈ M.carrier, ∃ PP ∈ M.carrier, ∃ L ∈ M.carrier, AtS S w i k PP L ∧
      TableR PP L T B J E ∧ ReadsR T B PP L (P S hβ).P (P S hβ).le k E D (restrict s k) s) ∧
    FreeV S hβ Bd E t

/-- The condition `t` supports the first interpretation of the label at the stage `i`, and the
second interpretation lies between this one and the table. -/
def PreAt (i x t : ZFSet.{u}) : Prop :=
  ∃ s ∈ M.carrier, ∃ J ∈ M.carrier, ∃ D ∈ M.carrier, ∃ F ∈ M.carrier, ∃ E ∈ M.carrier,
    x = lab s J D F E ∧ (∃ k ∈ M.carrier, ∃ PP ∈ M.carrier, ∃ L ∈ M.carrier, ∃ k' ∈ M.carrier,
      ∃ PP' ∈ M.carrier, ∃ L' ∈ M.carrier, AtS S w i k PP L ∧ AtS S w (insert i i) k' PP' L' ∧
      TableR PP L T B J F ∧ TableR PP' L' T B J E ∧
      ReadsR T B PP' L' (P S hβ).P (P S hβ).le k' E D (restrict s k') s ∧
      ReadsR T B PP L PP' L' k F E (restrict s k) (restrict s k')) ∧ FreeV S hβ Bd F t

/-- The label `x'` refines `x` and fulfils the task with number `i`. -/
def Ref (i x' x : ZFSet.{u}) : Prop :=
  ∃ s ∈ M.carrier, ∃ J ∈ M.carrier, ∃ D ∈ M.carrier, ∃ F ∈ M.carrier, ∃ E ∈ M.carrier,
    x = lab s J D F E ∧
  ∃ s' ∈ M.carrier, ∃ J' ∈ M.carrier, ∃ D' ∈ M.carrier, ∃ F' ∈ M.carrier, ∃ E' ∈ M.carrier,
    x' = lab s' J' D' F' E' ∧
    (∀ u ∈ M.carrier, ∀ t ∈ M.carrier, ∀ X ∈ M.carrier, ∀ X' ∈ M.carrier,
      ZFSet.pair u (ZFSet.pair t X) ∈ D → ZFSet.pair u (ZFSet.pair t X') ∈ D' → X ⊆ X') ∧
    (∀ t ∈ Y, dom t ∈ i → ∃ X ∈ B, ZFSet.pair t X ∉ Bd ∧
      ZFSet.pair s' (ZFSet.pair t X) ∈ D') ∧
    ∃ c ∈ N, (∃ j ∈ ZFSet.omega, ZFSet.pair i (ZFSet.pair c j) ∈ e) ∧
      (DenseR T (P S hβ).P (P S hβ).le c → ∃ t ∈ Y, ∃ d ∈ N, (P S hβ).Le s' d ∧
        ZFSet.pair d t ∈ c) ∧
      ((∃ J₁ ∈ O, TableR (P S hβ).P (P S hβ).le T B J₁ c) → ∃ m ∈ ZFSet.omega, ∀ t ∈ Y,
        m ⊆ dom t → ∀ u ∈ M.carrier, ∀ X ∈ M.carrier, ∀ X' ∈ M.carrier,
          ZFSet.pair u (ZFSet.pair t X) ∈ c → ZFSet.pair u (ZFSet.pair t X') ∈ D' → X ⊆ X')

/-- The set of labels. -/
noncomputable def labels : ZFSet.{u} := ZFSet.sep (fun x ↦ ∃ s ∈ N, ∃ J ∈ N, ∃ D ∈ N, ∃ F ∈ N,
  ∃ E ∈ N, x = lab s J D F E ∧ s ∈ (P S hβ).P ∧ J ∈ O ∧ TableR (P S hβ).P (P S hβ).le T B J D) N

variable {S hβ T B O Y Bd N w e}

/-- The set of labels belongs to the model. -/
theorem labels_mem (hT : T ∈ M.carrier) (hB : B ∈ M.carrier) (hO : O ∈ M.carrier)
    (hN : N ∈ M.carrier) : labels S hβ T B O N ∈ M.carrier := by
  have hP := (P S hβ).P_mem
  have hL := (P S hβ).le_mem
  unfold labels TableR lab
  exact sep_mem_of_definable (by zfdef) hN

theorem definable_sup (hT : T ∈ M.carrier) (hB : B ∈ M.carrier) (hBd : Bd ∈ M.carrier)
    (hw : w ∈ M.carrier) : Definable3 M.carrier (Sup S hβ T B Bd w) := by
  have hP := (P S hβ).P_mem
  have hL := (P S hβ).le_mem
  have hle := definable_le (P S hβ)
  have hG := csIterGraph_mem S
  unfold Sup FreeV AtS TableR ReadsR lab
  zfdef [hle]

theorem definable_pre (hT : T ∈ M.carrier) (hB : B ∈ M.carrier) (hBd : Bd ∈ M.carrier)
    (hw : w ∈ M.carrier) : Definable3 M.carrier (PreAt S hβ T B Bd w) := by
  have hP := (P S hβ).P_mem
  have hL := (P S hβ).le_mem
  have hle := definable_le (P S hβ)
  have hG := csIterGraph_mem S
  unfold PreAt FreeV AtS TableR ReadsR lab
  zfdef [hle]

theorem definable_ref (hT : T ∈ M.carrier) (hB : B ∈ M.carrier) (hO : O ∈ M.carrier)
    (hY : Y ∈ M.carrier) (hBd : Bd ∈ M.carrier) (hN : N ∈ M.carrier) (he : e ∈ M.carrier) :
    Definable3 M.carrier (Ref S hβ T B O Y Bd N e) := by
  have hP := (P S hβ).P_mem
  have hL := (P S hβ).le_mem
  have hle := definable_le (P S hβ)
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  unfold Ref DenseR TableR lab
  zfdef [hle]

end Relations

section Iff

variable {M : CTM.{u}} {S : CSIterSpec M κ} {hβ : β ∈ insert κ κ} {i : ℕ}

/-- The components of the elements of a set in the model belong to the model. -/
theorem triple_mem {u z a : ZFSet.{u}} (hE : E ∈ M.carrier)
    (h : ZFSet.pair u (ZFSet.pair z a) ∈ E) :
    u ∈ M.carrier ∧ z ∈ M.carrier ∧ a ∈ M.carrier := by
  obtain ⟨h1, h2⟩ := PartitionPromise.pair_mem_parts (trans hE h)
  exact ⟨h1, PartitionPromise.pair_mem_parts h2⟩

/-- Freeness for tables, by a formula. -/
theorem freeV_iff {Q : ForcingPoset M.carrier} (hC : Codes M.carrier A B W b v O Y Bd)
    (hE : Table Q (finSeqs A) B J E) : FreeV S hβ Bd E t ↔ Free (P S hβ) b v E t := by
  constructor
  · intro h u hu n X hX
    by_contra hc
    exact h u hu.mem_left hu _ ((hC.bad _ _).mpr ⟨(hE.mem hX).2.2, n, rfl, hc⟩) hX
  · intro h u _ hu x hx hux
    obtain ⟨-, h1⟩ := ZFSet.pair_mem_prod.mp (hE.sub hux)
    obtain ⟨t', -, X, -, rfl⟩ := ZFSet.mem_prod.mp h1
    obtain ⟨-, n, rfl, h2⟩ := (hC.bad _ _).mp hx
    exact h2 (h u hu n X hux)

/-- Members of a label of the model. -/
structure InM (M : CTM.{u}) (s J D F E : ZFSet.{u}) : Prop where
  s : s ∈ M.carrier
  J : J ∈ M.carrier
  D : D ∈ M.carrier
  F : F ∈ M.carrier
  E : E ∈ M.carrier

theorem sup_iff (hC : Codes M.carrier A B W b v O Y Bd) (hw : ZFSet.IsFunc ZFSet.omega C w)
    (hi : stage w i ∈ insert κ κ) (h : InM M s J D F E) :
    Sup S hβ (finSeqs A) B Bd w (zfNat i) (lab s J D F E) t ↔
      Table (P S hi) (finSeqs A) B J E ∧
        Reads A B (P S hi) (P S hβ) (stage w i) E D (restrict s (stage w i)) s ∧
        Free (P S hβ) b v E t := by
  constructor
  · rintro ⟨_, -, _, -, _, -, _, -, _, -, he, ⟨k, -, PP, -, L, -, h1, h2, h3⟩, h4⟩
    obtain ⟨rfl, rfl, rfl, rfl, rfl⟩ := lab_inj.mp he
    obtain ⟨rfl, rfl, rfl⟩ := h1.eq hw hi
    exact ⟨tableR_iff.mp h2, h3, (freeV_iff hC (tableR_iff.mp h2)).mp h4⟩
  · rintro ⟨h1, h2, h3⟩
    exact ⟨_, h.s, _, h.J, _, h.D, _, h.F, _, h.E, rfl, ⟨_, csIter_mem_M S hi, _,
      (P S hi).P_mem, _, (P S hi).le_mem, atS_stage hw hi, tableR_iff.mpr h1, h2⟩,
      (freeV_iff hC h1).mpr h3⟩

theorem preAt_iff (hC : Codes M.carrier A B W b v O Y Bd) (hw : ZFSet.IsFunc ZFSet.omega C w)
    (hi : stage w i ∈ insert κ κ) (hi' : stage w (i + 1) ∈ insert κ κ) (h : InM M s J D F E) :
    PreAt S hβ (finSeqs A) B Bd w (zfNat i) (lab s J D F E) t ↔
      Table (P S hi) (finSeqs A) B J F ∧ Table (P S hi') (finSeqs A) B J E ∧
        Reads A B (P S hi') (P S hβ) (stage w (i + 1)) E D (restrict s (stage w (i + 1))) s ∧
        Reads A B (P S hi) (P S hi') (stage w i) F E (restrict s (stage w i))
          (restrict s (stage w (i + 1))) ∧ Free (P S hβ) b v F t := by
  constructor
  · rintro ⟨_, -, _, -, _, -, _, -, _, -, he, ⟨k, -, PP, -, L, -, k', -, PP', -, L', -,
      h1, h1', h2, h3, h5, h6⟩, h4⟩
    obtain ⟨rfl, rfl, rfl, rfl, rfl⟩ := lab_inj.mp he
    obtain ⟨rfl, rfl, rfl⟩ := h1.eq hw hi
    have h1' : AtS S w (zfNat (i + 1)) k' PP' L' := h1'
    obtain ⟨rfl, rfl, rfl⟩ := h1'.eq hw hi'
    exact ⟨tableR_iff.mp h2, tableR_iff.mp h3, h5, h6, (freeV_iff hC (tableR_iff.mp h2)).mp h4⟩
  · rintro ⟨h1, h2, h3, h4, h5⟩
    have h6 : AtS S w (insert (zfNat i) (zfNat i)) _ _ _ := atS_stage hw hi'
    exact ⟨_, h.s, _, h.J, _, h.D, _, h.F, _, h.E, rfl, ⟨_, csIter_mem_M S hi, _,
      (P S hi).P_mem, _, (P S hi).le_mem, _, csIter_mem_M S hi', _, (P S hi').P_mem, _,
      (P S hi').le_mem, atS_stage hw hi, h6, tableR_iff.mpr h1, tableR_iff.mpr h2, h3, h4⟩,
      (freeV_iff hC h1).mpr h5⟩

/-- The relation of refinement in terms of tables. -/
structure Refines (Q : ForcingPoset M.carrier) (A B W N : ZFSet.{u}) (b v : ℕ → ZFSet.{u})
    (e : ZFSet.{u}) (i : ℕ) (D s' D' : ZFSet.{u}) : Prop where
  under : Under D D'
  safe : ∀ l < i, ∃ X ⊆ v l, ZFSet.pair s' (ZFSet.pair (b l) X) ∈ D'
  task : ∃ c ∈ N, (∃ j ∈ ZFSet.omega, ZFSet.pair (zfNat i) (ZFSet.pair c j) ∈ e) ∧
    Fulfils Q A B W N b c D' s'

theorem ref_iff (hC : Codes M.carrier A B W b v O Y Bd) (g : Guide M.carrier N A W b v)
    (hN : N ∈ M.carrier) (h : InM M s J D F E) (h' : InM M s' J' D' F' E')
    (hD' : Table (P S hβ) (finSeqs A) B J' D') :
    Ref S hβ (finSeqs A) B O Y Bd N e (zfNat i) (lab s' J' D' F' E') (lab s J D F E) ↔
      Refines (P S hβ) A B W N b v e i D s' D' := by
  have hYb (n : ℕ) : b n ∈ Y := (hC.path _).mpr ⟨n, rfl⟩
  constructor
  · rintro ⟨_, -, _, -, _, -, _, -, _, -, he, _, -, _, -, _, -, _, -, _, -, he', h1, h2, c, hc, h3,
      h4, h5⟩
    obtain ⟨rfl, rfl, rfl, rfl, rfl⟩ := lab_inj.mp he
    obtain ⟨rfl, rfl, rfl, rfl, rfl⟩ := lab_inj.mp he'
    refine ⟨fun w t X X' hX hX' ↦ ?_, fun l hl ↦ ?_, c, hc, h3, fun hd ↦ ?_, fun ⟨m, hm⟩ ↦ ?_⟩
    · obtain ⟨a1, a2, a3⟩ := triple_mem h.D hX
      exact h1 _ a1 _ a2 _ a3 _ (triple_mem h'.D hX').2.2 hX hX'
    · obtain ⟨X, hX, h6, h7⟩ := h2 _ (hYb l) (by rw [g.length]; exact zfNat_mem_iff.mpr hl)
      refine ⟨X, ?_, h7⟩
      by_contra hc'
      exact h6 ((hC.bad _ _).mpr ⟨hX, l, rfl, hc'⟩)
    · obtain ⟨t, ht, d, hd', h6, h7⟩ := h4 hd
      obtain ⟨n, rfl⟩ := (hC.path _).mp ht
      exact ⟨n, d, hd', h6, h7⟩
    · obtain ⟨m, hm', h6⟩ := h5 ⟨_, (hC.widths _).mpr ⟨m, rfl⟩, tableR_iff.mpr hm⟩
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm'
      refine ⟨m, fun l hl w X X' hX hX' ↦ ?_⟩
      obtain ⟨a1, -, a3⟩ := triple_mem h'.D hX'
      exact h6 _ (hYb l) (by rw [g.length]; exact zfNat_subset_iff.mpr hl) _ a1 _
        (triple_mem (trans hN hc) hX).2.2 _ a3 hX hX'
  · rintro ⟨h1, h2, c, hc, h3, h4⟩
    refine ⟨_, h.s, _, h.J, _, h.D, _, h.F, _, h.E, rfl, _, h'.s, _, h'.J, _, h'.D, _, h'.F, _,
      h'.E, rfl, fun u _ t _ X _ X' _ ↦ h1 u t X X', fun t ht hd ↦ ?_, c, hc, h3, fun hd ↦ ?_,
      fun ⟨J₁, hJ₁, ht⟩ ↦ ?_⟩
    · obtain ⟨n, rfl⟩ := (hC.path _).mp ht
      rw [g.length] at hd
      obtain ⟨X, hX, h5⟩ := h2 n (zfNat_mem_iff.mp hd)
      refine ⟨X, (hD'.mem h5).2.2, fun h6 ↦ ?_, h5⟩
      obtain ⟨-, n', h7, h8⟩ := (hC.bad _ _).mp h6
      have h9 := g.length n
      rw [h7, g.length] at h9
      exact h8 (zfNat_injective h9 ▸ hX)
    · obtain ⟨n, d, hd', h6, h7⟩ := h4.dense hd
      exact ⟨_, hYb n, d, hd', h6, h7⟩
    · obtain ⟨m, rfl⟩ := (hC.widths _).mp hJ₁
      obtain ⟨m', h6⟩ := h4.table ⟨m, tableR_iff.mp ht⟩
      refine ⟨_, zfNat_mem_omega m', fun t ht hd u _ X _ X' _ ↦ ?_⟩
      obtain ⟨n, rfl⟩ := (hC.path _).mp ht
      rw [g.length] at hd
      exact h6 n (zfNat_subset_iff.mp hd) u X X'

/-- Labels are determined by a condition and tables in the submodel. -/
theorem exists_of_mem_labels (hC : Codes M.carrier A B W b v O Y Bd)
    (h : x ∈ labels S hβ (finSeqs A) B O N) : ∃ s ∈ N, ∃ J ∈ N, ∃ D ∈ N, ∃ F ∈ N, ∃ E ∈ N,
      x = lab s J D F E ∧ s ∈ (P S hβ).P ∧ (∃ m : ℕ, J = slice A B W (zfNat m)) ∧
      Table (P S hβ) (finSeqs A) B J D := by
  obtain ⟨-, s, hs, J, hJ, D, hD, F, hF, E, hE, rfl, h1, h2, h3⟩ := ZFSet.mem_sep.mp h
  exact ⟨s, hs, J, hJ, D, hD, F, hF, E, hE, rfl, h1, (hC.widths _).mp h2, tableR_iff.mp h3⟩

/-- Labels from a condition and tables in the submodel. -/
theorem mem_labels {m : ℕ} (hC : Codes M.carrier A B W b v O Y Bd) (hm : Model M.carrier θ N)
    (hIn : InN N A B K W) (hs : s ∈ N) (hsP : s ∈ (P S hβ).P) (hD : D ∈ N)
    (ht : Tab A B W (P S hβ) (zfNat m) D) (hF : F ∈ N) (hE : E ∈ N) :
    lab s (slice A B W (zfNat m)) D F E ∈ labels S hβ (finSeqs A) B O N := by
  have pr {a b : ZFSet.{u}} (ha : a ∈ N) (hb : b ∈ N) : ZFSet.pair a b ∈ N :=
    elemSubmodel_pair_mem hm.mem hm.regular hm.omega hm.elem.2.2 ha hb
  have hJ := slice_in hm hIn (nat_in hm hs m)
  exact ZFSet.mem_sep.mpr ⟨pr hs (pr hJ (pr hD (pr hF hE))), s, hs, _, hJ, D, hD, F, hF, E, hE,
    rfl, hsP, (hC.widths _).mpr ⟨m, rfl⟩, tableR_iff.mpr ht⟩

end Iff

end TopologyByExample.Forcing.FanIteration
