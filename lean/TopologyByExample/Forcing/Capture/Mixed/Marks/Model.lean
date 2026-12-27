/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Marks.Obstruction
public import TopologyByExample.Forcing.TreePoset.Main

/-!
# Data in a countable submodel

A finite family of protected paths through the height of a countable
elementary submodel need not belong to it. Its cuts do, since each
individual tree has countable levels.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMarks

open TransitiveModel PPointLimit TreePoset CaptureEvents

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {P : ForcingPoset V}
  {A B C D E F H I J K L R S T U X Y Z : ZFSet.{u}}
  {a b c d e f g h i j k l m n p q r s t u v w x y z α β γ δ η θ ξ : ZFSet.{u}}
  {G : Set ZFSet.{u}}

/-- The model contains the fixed parameters of the construction. -/
structure Parameters (P : ForcingPoset V) (A K : ZFSet.{u}) : Prop where
  order : P.P ∈ K
  relation : P.le ∈ K
  family : A ∈ K
  finite : fins V ∈ K

/-- The parameters can be read from any condition. -/
theorem parameters (hk : Model V θ K) (hp : p ∈ conditions P A) (hk' : p ∈ K) :
    Parameters P A K := by
  obtain ⟨a, F, rfl⟩ := unpack hp
  have ht := hk.unpair (hk.unpair hk').1
  exact ⟨(hk.unpair ht.1).1, (hk.unpair ht.1).2, (hk.unpair ht.2).1, (hk.unpair ht.2).2⟩

/-- A finite family of paths through a prescribed height, in designated
trees belonging to the submodel. -/
structure Paths (V : Set ZFSet.{u}) [TransitiveModel V] (A K δ B : ZFSet.{u}) : Prop where
  finite : Set.Finite {x | x ∈ B}
  branch : ∀ d ∈ B, IsBranch V δ d
  targets : ∀ T x, ZFSet.pair T x ∈ B → T ∈ A
  model : ∀ T x, ZFSet.pair T x ∈ B → T ∈ K

/-- The cuts are finite sets of nodes. -/
theorem Paths.fins (h : Paths V A K δ B) : cut V B α ∈ TreePoset.fins V :=
  cut_mem_fins (funs_of_branch h.branch) h.finite

/-- All cut nodes are from the designated trees. -/
theorem Paths.within (h : Paths V A K δ B) : Within A (cut V B α) := by
  intro c hc
  obtain ⟨hn, -, d, hd, he⟩ := mem_cut.mp hc
  obtain ⟨T, -, x, hx, rfl⟩ := mem_nodes.mp hn
  obtain ⟨U, z, he', _, y, rfl, rfl, -⟩ := he
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
  exact ⟨_, h.targets _ _ hd, _, hx, rfl⟩

/-- A cut at a model ordinal belongs to the model. -/
theorem Paths.cut_mem (h : Paths V A K δ B) (hk : Model V θ K) (hα : α ∈ K) :
    cut V B α ∈ K :=
  model_cut_mem hk (funs_of_branch h.branch) h.finite h.model hα

/-- All nodes of a cut are on the indicated level. -/
theorem level_cut : Level (cut V B α) α := fun _ h ↦ (mem_cut.mp h).2.1

/-- All initial segments of free paths remain free. -/
theorem free_cut (h : Free B a) : Free (cut V B α) a := by
  intro c hc e he hec
  obtain ⟨-, -, d, hd, hcd⟩ := mem_cut.mp hc
  exact h d hd e he (hec.trans hcd)

/-- A free cut above all the marks suffices to protect the paths. -/
theorem Paths.free_of_cut (h : Paths V A K δ B) (hα : α ∈ δ)
    (hb : Bound a α) (hf : Free (cut V B α) a) : Free B a := by
  intro d hd e he hed
  obtain ⟨c, hc, hcd⟩ := (h.branch _ hd).exists_cut hd hα
  exact hf c hc e he (nodeLe_of_level (funs_of_branch h.branch) hd hed hcd (hb _ he)
    (level_cut _ hc))

/-- A model condition has a bound on its marks below the height of the model. -/
theorem Condition.model_bound (h : Condition P A a F) (hk : Model V θ K)
    (hp : pack P A a F ∈ K) : ∃ α ∈ Model.height V K, Bound a α := by
  have ha := (hk.unpair (hk.unpair hp).2).1
  obtain ⟨β, hβ, hb, -⟩ := h.room
  obtain ⟨α, hα, hα', h⟩ := hk.witness (hk.aleph1 hp) (P := Bound a)
    (pure_bound 1 0) [a] (by simpa using ha) (fun _ _ ↦ Iff.rfl) ⟨β, hβ, hb⟩
  exact ⟨_, mem_height hα hα', h⟩

/-- A pattern trace on a model meets all its pattern dense sets. -/
def Full (P : ForcingPoset V) (K : ZFSet.{u}) (G : Set ZFSet.{u}) :=
  ∀ D ∈ K, D ⊆ P.P → P.IsDense D → ∃ u ∈ D, u ∈ K ∧ u ∈ G

/-- The countable chain condition makes every generic full on the model. -/
theorem full_of_generic (hk : Model V θ K) (hp : P.P ∈ K) (hl : P.le ∈ K)
    (hc : HasCCC V P) (hg : IsGeneric P G) : Full P K G := by
  intro D hd hs hh
  obtain ⟨A, ha, hm, had⟩ := elemSubmodel_exists_maxAntichain_in hk.mem hk.regular
    hk.elem.2.2 P hp hl hd hs hh
  have hav := hk.trans ha
  have hsub := hk.countable_subset ha (hc _ hav hm.1)
  have hf : Definable1 V fun p ↦ ∃ a ∈ A, P.Le p a := by zfdef [definable_le P]
  obtain ⟨p, hpg, ⟨a, ha, hpa⟩, -⟩ := hg.meets_definable_denseBelow hg.one_mem hf fun q hq _ ↦ by
    obtain ⟨a, ha, r, hr, hrq, hra⟩ := hm.2 _ hq
    exact ⟨r, hr, hrq, a, ha, hra⟩
  exact ⟨_, had ha, hsub ha, hg.upward hpg hpa.mem_right hpa⟩

end TopologyByExample.Forcing.CaptureMarks
