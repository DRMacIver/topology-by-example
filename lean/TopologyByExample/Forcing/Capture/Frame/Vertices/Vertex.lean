/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Vertices.Extend
public import TopologyByExample.Forcing.Capture.Frame.Vertices.Section
public import TopologyByExample.Forcing.Cardinals.AlephOneBounds
public import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.Definability.Choice

/-!
# Choosing a new vertex

Select a branch meeting every section test and avoiding all old vertices.
The witnesses give predense sections in all coordinates, to be retained
as additional seals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureVertices

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {J K X T m D k x A I B : ZFSet.{u}}

/-- A section suffices if each of its tuples lifts to a tuple of the original family
hit at the distinguished coordinate. -/
def Lifts (m D k x A : ZFSet.{u}) : Prop :=
  ∀ q ∈ A, ∃ d ∈ D, InTreeBody x (apply d k) ∧ ∀ i ∈ m, i ≠ k → apply q i = apply d i

/-- Sections of all old seals have been admitted as new seals. -/
def Sections (V : Set ZFSet.{u}) (K x K' : ZFSet.{u}) : Prop :=
  ∀ m ∈ ZFSet.omega.{u}, ∀ D ∈ V, ZFSet.pair m D ∈ K → ∀ k ∈ m,
    ∃ A ∈ V, ZFSet.pair m A ∈ K' ∧ Lifts m D k x A

/-- Formation of all sections is first-order. -/
theorem definable_sections : Definable3 V (Sections V) := by
  unfold Sections Lifts
  zfdef [definable_body]

/-- For each old seal and position there is a predense section at the chosen vertex. -/
def HasSections (V : Set ZFSet.{u}) (J K x : ZFSet.{u}) : Prop :=
  ∀ m D, ZFSet.pair m D ∈ K → ∀ k ∈ m,
    ∃ A ∈ V, Predense J m A ∧ Lifts m D k x A

private theorem has_section (hJ : Forest V J) (hs : Seals V J K)
    (hx : x ∈ cantorRealsIn V)
    (h : ∀ z ∈ addresses J K, ∃ S ∈ J, InTreeBody x S ∧ SectionTest V J z S) :
    HasSections V J K x := by
  intro m D hd k hk
  obtain ⟨hm, hdv, hD⟩ := hs.get hd
  have hv := trans (omega_mem (M := V)) hm
  have hkv := trans hv hk
  have hxv := trans cantorRealsIn_mem hx
  let R (q : ZFSet.{u}) := ∃ d ∈ D, InTreeBody x (apply d k) ∧
    ∀ i ∈ m, i ≠ k → apply q i = apply d i
  have hr : Definable1 V R := by unfold R; zfdef [definable_body]
  have ha := sep_mem_of_definable hr (funs_mem hm hJ.mem)
  refine ⟨_, ha, ⟨fun _ he ↦ ZFSet.mem_funs.mp (ZFSet.mem_sep.mp he).1,
    fun q hq ↦ ?_⟩, fun _ he ↦ (ZFSet.mem_sep.mp he).2⟩
  have hz : ZFSet.pair (ZFSet.pair m D) (ZFSet.pair k q) ∈ addresses J K :=
    ZFSet.pair_mem_prod.mpr ⟨hd, ZFSet.pair_mem_prod.mpr
      ⟨isOrdinal_omega.isTransitive.mem_trans hk hm, mem_finSeqs.mpr ⟨_, hm, hq⟩⟩⟩
  obtain ⟨S, -, hxS, ht⟩ := h _ hz
  obtain ⟨d, hd', hle, h'⟩ := ht _ hm _ hdv _ hk _ (func_mem hm hJ.mem hq) rfl hq
  have hqk := apply_mem_codomain hq hk
  obtain ⟨r, hr, he, he'⟩ := replace_entry hm (hD.1 d hd') hk hqk
  refine ⟨r, ZFSet.mem_sep.mpr ⟨ZFSet.mem_funs.mpr hr, d, hd', body_mono hxS hle, he'⟩,
    fun i hi ↦ ?_⟩
  by_cases hik : i = k
  · rw [hik, he]
    exact ⟨_, hqk, fun _ h ↦ h, fun _ h ↦ h⟩
  rw [he' i hi hik]
  exact h' i hi hik

/-- A new branch of the prescribed tree at which all sections are predense
and no pair of incompatible trees contains the branch. -/
theorem choose_vertex (hJ : Forest V J) (hcj : IsCountableIn V J)
    (hk : K ∈ V) (hck : IsCountableIn V K) (hs : Seals V J K)
    (hx : X ∈ V) (hcx : IsCountableIn V X) (hx' : X ⊆ cantorRealsIn V) (ht : T ∈ J) :
    ∃ x ∈ cantorRealsIn V, x ∉ X ∧ InTreeBody x T ∧
      (∀ S ∈ J, ∀ U ∈ J, ¬ Common J S U → ¬ (InTreeBody x S ∧ InTreeBody x U)) ∧
      HasSections V J K x := by
  have hf := finSeqs_mem_of_mem hJ.mem
  have ha : addresses J K ∈ V := prod_mem hk (prod_mem omega_mem hf)
  have hc : IsCountableIn V (addresses J K) :=
    isCountableIn_prod hk (prod_mem omega_mem hf) hck
      (isCountableIn_prod omega_mem hf isCountableIn_omega (countable_seqs hJ.mem hcj))
  have hp : ZFSet.prod J J ∈ V := prod_mem hJ.mem hJ.mem
  have hcp : IsCountableIn V (ZFSet.prod J J) := isCountableIn_prod hJ.mem hJ.mem hcj hcj
  obtain ⟨x, hxr, hb, h⟩ := (vertex_tests hJ hk hs hx hx').branch hJ
    (union_mem (union_mem ha hx) hp) (isCountableIn_union (union_mem ha hx) hp
      (isCountableIn_union ha hx hc hcx) hcp) ht
  refine ⟨x, hxr, fun he ↦ ?_, hb, fun S hS U hU hnc ↦ ?_,
    has_section hJ hs hxr fun z hz ↦ ?_⟩
  · obtain ⟨S, -, h', -, h, -⟩ := h _ (ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inr he))))
    exact h he h'
  · obtain ⟨R, -, h', -, -, hI⟩ :=
      h _ (ZFSet.mem_union.mpr (.inr (ZFSet.pair_mem_prod.mpr ⟨hS, hU⟩)))
    exact hI (ZFSet.pair_mem_prod.mpr ⟨hS, hU⟩) S hS U hU rfl hnc x hxr h'
  obtain ⟨S, hs', h', h, -⟩ := h _ (ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inl hz))))
  exact ⟨S, hs', h', h hz⟩

/-- Countably many instances of a definable relation have a countable family of
witnesses, each of which is used. -/
theorem countable_select {R : ZFSet.{u} → ZFSet.{u} → Prop} (hi : I ∈ V)
    (hc : IsCountableIn V I) (hb : B ∈ V) (hr : Definable2 V R)
    (h : ∀ i ∈ I, ∃ b ∈ B, R i b) :
    ∃ C ∈ V, IsCountableIn V C ∧ (∀ c ∈ C, ∃ i ∈ I, R i c) ∧ ∀ i ∈ I, ∃ c ∈ C, R i c := by
  obtain ⟨f, hf, hff, h⟩ := exists_selector_of_definable hi hb hr h
  refine ⟨_, ran_mem hf, isCountableIn_ran hi hc hf hff, fun c hc ↦ ?_,
    fun i hi ↦ ⟨_, mem_ran.mpr ⟨_, pair_apply_mem_of_isFunc hff hi⟩, h i hi⟩⟩
  obtain ⟨i, hi⟩ := mem_ran.mp hc
  have he := (ZFSet.pair_mem_prod.mp (hff.1 hi)).1
  exact ⟨_, he, apply_eq_of_mem (isFunction_of_isFunc hff) hi ▸ h _ he⟩

/-- All possible seals, allowing any internal family of finite tuples. -/
def labels (V : Set ZFSet.{u}) [TransitiveModel V] : ZFSet.{u} :=
  ZFSet.prod ZFSet.omega (powersetIn V (finSeqs (sacksP V)))

/-- The reservoir of possible seals belongs to the model. -/
theorem labels_mem : labels V ∈ V :=
  prod_mem omega_mem (powersetIn_mem (finSeqs_mem_of_mem sacksP_mem))

/-- Every predense family in a finite power of a forest has a label. -/
theorem Predense.label (h : Predense J m D) (hJ : Forest V J) (hm : m ∈ ZFSet.omega)
    (hd : D ∈ V) : ZFSet.pair m D ∈ labels V :=
  ZFSet.pair_mem_prod.mpr ⟨hm, (mem_powersetIn (finSeqs_mem_of_mem sacksP_mem)).mpr
    ⟨hd, fun _ he ↦ mem_finSeqs.mpr ⟨_, hm, isFunc_mono_right (h.1 _ he) hJ.sub⟩⟩⟩

/-- All seals are labels. -/
theorem Seals.subset (h : Seals V J K) (hJ : Forest V J) : K ⊆ labels V := by
  intro z hz
  obtain ⟨m, hm, D, hd, rfl, h⟩ := h _ hz
  exact h.label hJ hm hd

omit [TransitiveModel V] in
/-- The union of two families of seals is a family of seals. -/
theorem Seals.union {K' : ZFSet.{u}} (h : Seals V J K) (h' : Seals V J K') :
    Seals V J (K ∪ K') := fun _ hz ↦ (ZFSet.mem_union.mp hz).elim (h _) (h' _)

end TopologyByExample.Forcing.CaptureVertices
