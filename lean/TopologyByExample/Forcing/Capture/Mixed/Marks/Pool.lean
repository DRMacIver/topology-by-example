/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Marks.Ceiling
public import TopologyByExample.Forcing.Capture.Mixed.Marks.Schedule

/-!
# Pools for a fusion

The conditions need only come from submodels below a common
countable ceiling. The global set of paths contains the prescribed
protections and the actual nodes on that level in the relevant trees.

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

variable {N Q : ZFSet.{u}}

/-- A countable pool of conditions in countable elementary models
whose heights do not exceed the given countable ordinal. -/
structure Pool (P : ForcingPoset V) (A K N δ : ZFSet.{u}) : Prop where
  family : A ∈ V
  models : K ∈ V
  small : IsCountableIn V K
  mem : N ∈ V
  sub : N ⊆ conditions P A
  height : δ ∈ aleph1In V
  localize : ∀ p ∈ N, ∃ θ L, Model V θ L ∧ p ∈ L ∧ L ⊆ K ∧ Model.height V L ⊆ δ

/-- A single elementary submodel gives such a pool. -/
theorem pool (P : ForcingPoset V) (ha : A ∈ V) (hk : Model V θ K) :
    Pool P A K (conditions P A ∩ K) (Model.height V K) :=
  ⟨ha, hk.elem.1, hk.elem.2.1, inter_mem (conditions_mem P ha) hk.elem.1,
    fun _ h ↦ (ZFSet.mem_inter.mp h).1, hk.height_mem, fun _ hp ↦
      ⟨_, _, hk, (ZFSet.mem_inter.mp hp).2, fun _ h ↦ h, fun _ h ↦ h⟩⟩

/-- All the pool conditions belong to the ambient countable set. -/
theorem Pool.subset (h : Pool P A K N δ) : N ⊆ K := by
  intro p hp
  obtain ⟨_, _, -, hp, hs, -⟩ := h.localize p hp
  exact hs hp

/-- The pool is countable. -/
theorem Pool.count (h : Pool P A K N δ) : IsCountableIn V N :=
  isCountableIn_of_subset h.mem h.models h.subset h.small

/-- The conditions in the pool have room at the common ceiling. -/
theorem Pool.room (h : Pool P A K N δ) (hp : pack P A a F ∈ N) :
    Bound a δ ∧ ∀ Z ∈ F, Room P Z a δ := by
  obtain ⟨_, _, hk, hk', -, hs⟩ := h.localize _ hp
  exact ((pack_mem h.family).mp (h.sub hp)).ceiling hk hk' h.height hs

/-- Promises in pool conditions belong to the ambient set. -/
theorem Pool.known (h : Pool P A K N δ) (hp : pack P A a F ∈ N) (hz : Z ∈ F) : Z ∈ K := by
  obtain ⟨_, _, hk, hk', hs, -⟩ := h.localize _ hp
  have hf := (hk.unpair (hk.unpair hk').2).2
  exact hs (hk.countable_subset hf ((pack_mem h.family).mp (h.sub hp)).countable hz)

/-- Any node from such a promise is in a tree of the ambient set. -/
theorem Pool.target (h : Pool P A K N δ) (hp : pack P A a F ∈ N) (hz : Z ∈ F)
    (he : Gives Z p δ s) (hn : ZFSet.pair T x ∈ s) : T ∈ K := by
  obtain ⟨_, _, hk, hk', hs, -⟩ := h.localize _ hp
  have hf := (hk.unpair (hk.unpair hk').2).2
  have hc := (pack_mem h.family).mp (h.sub hp)
  exact hs ((hc.promise hz).model hk (parameters hk (h.sub hp) hk')
    (hk.countable_subset hf hc.countable hz) he hn)

/-- The nodes in designated trees of the ambient set on the common level. -/
def canopy (V : Set ZFSet.{u}) [TransitiveModel V] (A K δ : ZFSet.{u}) :=
  ZFSet.sep (fun d ↦ Lev d δ ∧ ∃ T ∈ A, T ∈ K ∧ ∃ x ∈ T, d = ZFSet.pair T x) (nodes V)

/-- The canopy belongs to the model. -/
theorem canopy_mem (ha : A ∈ V) (hk : K ∈ V) (hδ : δ ∈ aleph1In V) :
    canopy V A K δ ∈ V := by
  have hd := trans (aleph1In_mem (M := V)) hδ
  refine sep_mem_of_definable ?_ nodes_mem
  zfdef [def_lev]

/-- The initial protections plus the canopy are a pool of paths. -/
theorem Paths.canopy (h : Paths V A K δ B) (hδ : δ ∈ aleph1In V)
    (hx : C ∈ b3FinSubsetsIn V (B ∪ CaptureMarks.canopy V A K δ))
    (ha : A ∈ V) (hk : K ∈ V) (hb : B ∈ V) : Paths V A K δ C := by
  obtain ⟨hs, hf⟩ := (mem_finSubsetsIn_iff (union_mem hb (canopy_mem ha hk hδ))).mp hx
  refine ⟨hf, ?_, ?_, ?_⟩
  · intro d hd
    rcases ZFSet.mem_union.mp (hs hd) with hd | hd
    · exact h.branch d hd
    obtain ⟨hn, hl, -⟩ := ZFSet.mem_sep.mp hd
    exact isBranch_of_node hδ hn hl
  · intro T x hx
    rcases ZFSet.mem_union.mp (hs hx) with hx | hx
    · exact h.targets T x hx
    obtain ⟨-, -, _, ht, -, _, -, he⟩ := ZFSet.mem_sep.mp hx
    exact (ZFSet.pair_inj.mp he).1.symm ▸ ht
  · intro T x hx
    rcases ZFSet.mem_union.mp (hs hx) with hx | hx
    · exact h.model T x hx
    obtain ⟨-, -, _, -, ht, _, -, he⟩ := ZFSet.mem_sep.mp hx
    exact (ZFSet.pair_inj.mp he).1.symm ▸ ht

/-- All possible witnesses at the ceiling are from the canopy. -/
theorem Pool.cover (h : Pool P A K N δ) (hp : pack P A a F ∈ N) (hz : Z ∈ F)
    (he : Gives Z p δ s) : s ⊆ canopy V A K δ := by
  have hc := ((pack_mem h.family).mp (h.sub hp)).promise hz
  intro d hd
  obtain ⟨T, ht, x, hx, rfl⟩ := hc.within he d hd
  exact ZFSet.mem_sep.mpr ⟨(mem_fins.mp (hc.parts he).2.2).1 hd, hc.height he _ hd,
    _, ht, h.target hp hz he hd, _, hx, rfl⟩

end TopologyByExample.Forcing.CaptureMarks
