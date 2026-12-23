/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilterMiller.Poset
public import TopologyByExample.Forcing.FilterMiller.Param
public import TopologyByExample.Forcing.PartitionForcing.Slalom

/-!
# Skeletons over countable elementary submodels

Countable elementary submodels containing a suitable parameter are closed under the operations on
conditions used in the construction of a skeleton. So the extensions in that construction
can be chosen in the submodel, and this gives generic conditions.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.FilterMiller

open TransitiveModel PPointLimit PartitionForcing

variable {V : Set ZFSet.{u}} [TransitiveModel V] {N x : ZFSet.{u}} {p q d : Pre} {o s t : Finset ℕ}

/-- A property holds for all countable elementary submodels containing some parameter. -/
def Ev (V : Set ZFSet.{u}) [TransitiveModel V] (Φ : ZFSet.{u} → Prop) : Prop :=
  ∃ c ∈ V, ∀ θ N, Model V θ N → c ∈ N → Φ N

namespace Ev

variable {Φ Ψ : ZFSet.{u} → Prop}

/-- Two such properties hold together. -/
theorem and (h : Ev V Φ) (h' : Ev V Ψ) : Ev V (fun N ↦ Φ N ∧ Ψ N) := by
  obtain ⟨c, hc, h⟩ := h
  obtain ⟨d, hd, h'⟩ := h'
  refine ⟨_, pair_mem hc hd, fun θ N hm hN ↦ ?_⟩
  obtain ⟨h1, h2⟩ := elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 hN
  exact ⟨h θ N hm h1, h' θ N hm h2⟩

/-- Consequences of such a property hold in the same sense. -/
theorem mono (h : Ev V Φ) (h' : ∀ θ N, Model V θ N → Φ N → Ψ N) : Ev V Ψ :=
  let ⟨c, hc, h⟩ := h
  ⟨c, hc, fun θ N hm hN ↦ h' θ N hm (h θ N hm hN)⟩

/-- Each member of the model can serve as a parameter. -/
theorem mem (h : x ∈ V) : Ev V (fun N ↦ x ∈ N) := ⟨x, h, fun _ _ _ h ↦ h⟩

/-- There is a submodel with the property. -/
theorem exists_model (h : Ev V Φ) : ∃ θ N, Model V θ N ∧ Φ N := by
  obtain ⟨c, hc, h⟩ := h
  obtain ⟨θ, N, hm, hN⟩ := PartitionForcing.exists_model (V := V) (xs := [c]) (by simpa)
  exact ⟨θ, N, hm, h θ N hm (hN c (by simp))⟩

end Ev

/-- The code of a definable pair is definable. -/
theorem _root_.TopologyByExample.Forcing.DefTerm.cd {P : (ℕ → ZFSet.{u}) → Pre}
    (h : PTerm V P) : DefTerm V (fun ρ ↦ cd (P ρ)) := by
  refine ⟨fun ρ hρ ↦ (h.real hρ).cd, ?_⟩
  have hZ : DefinablePred V (fun ρ ↦ de (Finset ℕ) (ρ 0) ∈ (P (fun n ↦ ρ (n + 3))).Z) :=
    h.shift.shift.Z
  have hS : DefinablePred V (fun ρ ↦ de (Finset ℕ) (ρ 0) ∈ (P (fun n ↦ ρ (n + 3))).S) :=
    h.shift.shift.S
  have hs1 : DefTerm V (fun ρ ↦ snoc ∅ (ρ 0)) := .snoc (.const (empty_mem _)) (.var 0)
  have hs2 : DefTerm V (fun ρ ↦ snoc tag (ρ 0)) := .snoc (.const tag_mem_model) (.var 0)
  have hF := finSeqs_omega_mem (N := V)
  have h1 : DefinablePred V (fun ρ ↦ ∀ y ∈ V, y ∈ ρ 0 ↔ y ∈ finSeqs ZFSet.omega ∧
      ((∃ s ∈ (ZFSet.omega : ZFSet.{u}), de (Finset ℕ) s ∈ (P (fun n ↦ ρ (n + 1))).Z ∧
        y = snoc ∅ s) ∨ ∃ s ∈ (ZFSet.omega : ZFSet.{u}),
          de (Finset ℕ) s ∈ (P (fun n ↦ ρ (n + 1))).S ∧ y = snoc tag s)) := by
    zfdef [hZ, hS, hs1, hs2]
  refine h1.of_iff fun ρ hρ ↦ ?_
  have hi (y) : y ∈ FilterMiller.cd (P (fun n ↦ ρ (n + 1))) ↔ y ∈ finSeqs ZFSet.omega ∧
      ((∃ s ∈ (ZFSet.omega : ZFSet.{u}), de (Finset ℕ) s ∈ (P (fun n ↦ ρ (n + 1))).Z ∧
        y = snoc ∅ s) ∨ ∃ s ∈ (ZFSet.omega : ZFSet.{u}),
          de (Finset ℕ) s ∈ (P (fun n ↦ ρ (n + 1))).S ∧ y = snoc tag s) := by
    rw [FilterMiller.cd, ZFSet.mem_sep]
    simp only [exists_omega (α := Finset ℕ), de_en]
  constructor
  · intro h
    ext y
    constructor
    · exact fun hy ↦ (hi y).mpr ((h y (trans (hρ 0) hy)).mp hy)
    · exact fun hy ↦ (h y (trans finSeqs_omega_mem (cd_subset _ hy))).mpr ((hi y).mp hy)
  · intro h y _
    rw [h]
    exact hi y

/-- Submodels containing a suitable parameter are closed under a given definable operation on
two pairs and a finite set. -/
theorem ev_op {F : Pre → Pre → Finset ℕ → Pre}
    (h : PTerm V (fun ρ ↦ F (dp (ρ 0)) (dp (ρ 1)) (de (Finset ℕ) (ρ 2)))) :
    Ev V (fun N ↦ ∀ p q t, cd p ∈ N → cd q ∈ N → cd (F p q t) ∈ N) := by
  have hF := finSeqs_omega_mem (N := V)
  have h' : PTerm V (fun ρ ↦ F (dp (ρ 1)) (dp (ρ 2)) (de (Finset ℕ) (ρ 3))) := h.shift
  have hc := DefTerm.cd h'
  obtain ⟨T, hT, h⟩ := code_sections (V := V) (domains := [powersetIn V (finSeqs ZFSet.omega),
    powersetIn V (finSeqs ZFSet.omega), ZFSet.omega]) hF (by
      simp [powersetIn_mem hF, omega_mem]) (R := fun ν ↦
        ν 0 ∈ cd (F (dp (ν 1)) (dp (ν 2)) (de (Finset ℕ) (ν 3)))) (by zfdef [hc])
  refine ⟨T, hT, fun θ N hm hN p q t hp hq ↦ ?_⟩
  have hin {p : Pre} (hp : cd p ∈ N) : cd p ∈ N ∧ cd p ∈ powersetIn V (finSeqs ZFSet.omega) :=
    ⟨hp, (mem_powersetIn hF).mpr ⟨hm.trans hp, cd_subset p⟩⟩
  have ht : en t ∈ N :=
    elemSubmodel_omega_subset hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, hN⟩ (en_mem_omega t)
  have := h θ N hm hN [cd p, cd q, en t]
    (.cons (hin hp) (.cons (hin hq) (.cons ⟨ht, en_mem_omega t⟩ .nil)))
  convert this using 1
  ext y
  rw [ZFSet.mem_sep]
  change _ ↔ _ ∧ y ∈ cd (F (dp (cd p)) (dp (cd q)) (de (Finset ℕ) (en t)))
  rw [dp_cd, dp_cd, de_en]
  exact (and_iff_right_of_imp fun h ↦ cd_subset _ h).symm

/-- Submodels containing a suitable parameter contain pairs in a given definable relation with
their members, if there are any. -/
theorem ev_pick {W : ZFSet.{u}} (hW : W ∈ V) {R : ZFSet.{u} → Pre → Finset ℕ → Pre → Prop}
    (hR : DefinablePred V (fun ρ ↦ R (ρ 0) (dp (ρ 1)) (de (Finset ℕ) (ρ 2)) (dp (ρ 3)))) :
    Ev V (fun N ↦ ∀ e ∈ N, e ∈ W → ∀ p t, cd p ∈ N → (∃ d, RealP V d ∧ R e p t d) →
      ∃ d, cd d ∈ N ∧ R e p t d) := by
  have hF := finSeqs_omega_mem (N := V)
  have hR' : DefinablePred V (fun ρ ↦ R (ρ 1) (dp (ρ 2)) (de (Finset ℕ) (ρ 3)) (dp (ρ 0))) :=
    (hR.reindex (fun | 0 => 1 | 1 => 2 | 2 => 3 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl
  have hc : DefTerm V (fun ρ ↦ cd (dp (ρ 0))) := .cd (.dp (.var 0))
  obtain ⟨T, hT, h⟩ := code_sections (V := V) (domains := [W,
    powersetIn V (finSeqs ZFSet.omega), ZFSet.omega]) (powersetIn_mem hF) (by
      simp [powersetIn_mem hF, omega_mem, hW]) (R := fun ν ↦ ν 0 = cd (dp (ν 0)) ∧
        R (ν 1) (dp (ν 2)) (de (Finset ℕ) (ν 3)) (dp (ν 0))) (by zfdef [hc, hR'])
  refine ⟨T, hT, fun θ N hm hN e he heW p t hp hd ↦ ?_⟩
  have ht : en t ∈ N :=
    elemSubmodel_omega_subset hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, hN⟩ (en_mem_omega t)
  have := h θ N hm hN [e, cd p, en t] (.cons ⟨he, heW⟩ (.cons ⟨hp, (mem_powersetIn hF).mpr
    ⟨hm.trans hp, cd_subset p⟩⟩ (.cons ⟨ht, en_mem_omega t⟩ .nil)))
  obtain ⟨d, hdr, hd⟩ := hd
  obtain ⟨y, hyN, hy⟩ := hm.pick this ⟨cd d, by
    rw [ZFSet.mem_sep, mem_powersetIn hF]
    refine ⟨⟨hdr.cd, cd_subset d⟩, ?_⟩
    change cd d = cd (dp (cd d)) ∧ R e (dp (cd p)) (de (Finset ℕ) (en t)) (dp (cd d))
    rw [dp_cd, dp_cd, de_en]
    exact ⟨rfl, hd⟩⟩
  obtain ⟨-, hy⟩ := ZFSet.mem_sep.mp hy
  change y = cd (dp y) ∧ R e (dp (cd p)) (de (Finset ℕ) (en t)) (dp y) at hy
  rw [dp_cd, de_en] at hy
  exact ⟨dp y, hy.1 ▸ hyN, hy.2⟩

/-- A countable elementary submodel closed under the operations on conditions. -/
structure Closed (V : Set ZFSet.{u}) [TransitiveModel V] (N : ZFSet.{u}) : Prop where
  model : ∃ θ, Model V θ N
  above : ∀ p t, cd p ∈ N → cd (above t p) ∈ N
  remove : ∀ p t, cd p ∈ N → cd ⟨p.Z, p.S \ {t}⟩ ∈ N
  join : ∀ p d t, cd p ∈ N → cd d ∈ N → cd ⟨d.Z, {s ∈ p.S | ¬ Ext t s} ∪ d.S⟩ ∈ N

/-- Submodels containing a suitable parameter are closed under the operations. -/
theorem ev_closed : Ev V (Closed V) := by
  have h1 := ev_op (V := V) (F := fun p _ t ↦ above t p) (by pdef)
  have h2 := ev_op (V := V) (F := fun p _ t ↦ ⟨p.Z, p.S \ {t}⟩) (by pdef)
  have h3 := ev_op (V := V) (F := fun p d t ↦ ⟨d.Z, {s ∈ p.S | ¬ Ext t s} ∪ d.S⟩) (by pdef)
  refine (h1.and (h2.and h3)).mono fun θ N hm ⟨h1, h2, h3⟩ ↦ ⟨⟨θ, hm⟩, fun p t hp ↦ h1 p p t hp hp,
    fun p t hp ↦ h2 p p t hp hp, h3⟩

/-- The members of the submodel are in the model. -/
theorem Closed.trans (h : Closed V N) (hx : x ∈ N) : x ∈ V := let ⟨_, hm⟩ := h.model; hm.trans hx

/-- The submodel belongs to the model. -/
theorem Closed.mem (h : Closed V N) : N ∈ V := let ⟨_, hm⟩ := h.model; hm.elem.1

/-- Pairs with a code in the submodel belong to the model. -/
theorem Closed.real (h : Closed V N) (hp : cd p ∈ N) : RealP V p := realP_iff.mpr (h.trans hp)

/-- Nonempty members of the submodel have elements in it. -/
theorem Closed.pick (h : Closed V N) (hx : x ∈ N) (hne : ∃ y, y ∈ x) : ∃ y ∈ N, y ∈ x :=
  let ⟨_, hm⟩ := h.model; hm.pick hx hne

/-- If a condition of the submodel has an extension in `D j` with a given stem, then it has an
extension in `R j` with that stem in the submodel. -/
def Reflects (V : Set ZFSet.{u}) (N : ZFSet.{u}) (D R : ℕ → Pre → Prop) : Prop :=
  ∀ j t p, cd p ∈ N → (∃ d, RealP V d ∧ D j d ∧ Cond d t ∧ Below' d p) →
    ∃ d, cd d ∈ N ∧ R j d ∧ Cond d t ∧ Below' d p

/-- Every condition in the submodel has an extension with the same stem, whose parts above the
nodes are below conditions of the submodel in given dense sets. -/
theorem Closed.skeleton (h : Closed V N) {D R : ℕ → Pre → Prop} (hD : DefNP V D) (hR : DefNP V R)
    (hN : Reflects V N D R)
    (hcut : ∀ j d t, RealP V d → D j d → Cond d t → D j (FilterMiller.above t d))
    (hp : cd p ∈ N) (hpo : Cond p o)
    (hdense : ∀ q s j, RealP V q → Cond q s → Below' q p →
      ∃ d t, RealP V d ∧ D j d ∧ Cond d t ∧ Below' d q) :
    ∃ q, RealP V q ∧ Cond q o ∧ Below' q p ∧ ∀ s ∈ q.S, s ≠ o →
      ∃ d, cd d ∈ N ∧ R (rank q.S s) d ∧ Cond d s ∧ Below' (FilterMiller.above s q) d := by
  have hNV := h.mem
  have hcd : DefP V (fun p ↦ cd p ∈ N) := by
    have h1 : DefTerm V (fun ρ ↦ cd (dp (ρ 0))) := .cd (.dp (.var 0))
    unfold DefP
    zfdef [h1]
  have hR' : DefNP V (fun j d ↦ cd d ∈ N ∧ R j d) :=
    ((hcd.reindex fun _ ↦ 1).of_iff fun _ _ ↦ Iff.rfl).and hR
  obtain ⟨q, hq, hqo, hqp, h'⟩ := exists_skeleton (N := V) hcd hR' hD
    (fun p t _ hp ↦ h.remove p t hp) (fun p d j t _ hp _ hd ↦ h.join p d t hp hd.1)
    (fun p t j _ hp hd ↦ by
      obtain ⟨d, hd, hDd, hdt, hle⟩ := hN j t _ (h.above p t hp) hd
      exact ⟨d, h.real hd, ⟨hd, hDd⟩, hdt, hle⟩) hcut (h.real hp) hp hpo hdense
  refine ⟨q, hq, hqo, hqp, fun s hs hso ↦ ?_⟩
  obtain ⟨d, -, hd, h1, h2⟩ := h' s hs hso
  exact ⟨d, hd.1, hd.2, h1, h2⟩

/-- Every condition below a skeleton is compatible with members of all the dense sets. -/
theorem exists_compat {D : ℕ → Pre → Prop} {q r : Pre} {u : Finset ℕ}
    (hq : ∀ s ∈ q.S, s ≠ o → ∃ d, cd.{u} d ∈ N ∧ D (rank q.S s) d ∧ Cond d s ∧
      Below' (above s q) d)
    (hqo : Cond q o) (hr : Cond r u) (hrq : Below' r q) {n : ℕ} (hn : 0 < n) :
    ∃ t ∈ r.S, ∃ s ∈ q.S, s ≠ o ∧ Ext s t ∧ ∃ d, cd.{u} d ∈ N ∧ D n d ∧ Cond d s ∧
      Below' (above s q) d ∧ Below' (above t r) d := by
  obtain ⟨t, ht, htn, -⟩ := exists_rank hr hrq.sub n
  obtain ⟨s, hs, hst, hsn⟩ := exists_rank_eq (hrq.sub ht) htn
  have hso : s ≠ o := by
    rintro rfl
    have : rank q.S s = 0 := rank_eq_zero fun u hu h1 ↦ h1.antisymm (hqo.ext u hu)
    omega
  obtain ⟨d, hd, hDd, hds, hle⟩ := hq s hs hso
  refine ⟨t, ht, s, hs, hso, hst, d, hd, hsn ▸ hDd, hds, hle, .trans ⟨fun z hz ↦ ?_, fun v hv ↦ ?_⟩
    hle⟩
  · obtain ⟨y, hy, hyz⟩ := hrq.refine z hz.1
    exact ⟨y, ⟨hy, (hz.2.anti hst.1).mono hyz⟩, hyz⟩
  · exact ⟨hrq.sub hv.1, hst.trans hv.2⟩

end TopologyByExample.Forcing.FilterMiller
