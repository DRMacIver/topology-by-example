/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilterMiller.Decide
public import TopologyByExample.Forcing.FilterMiller.Proper
public import TopologyByExample.Forcing.FilterMiller.Windows
public import TopologyByExample.Forcing.Layer028
public import TopologyByExample.Forcing.PPoint.LimitGenerate
public import TopologyByExample.Forcing.PPoint.Proper

/-!
# The forcing with big families preserves P-points

Every condition has an extension with the same stem for which the numbers in a member of the
P-point, or the numbers outside the named set for such a member, are decided above all nodes
far from the stem. If one of the two cases is dense, a skeleton has this property at all nodes. We
divide `ω` into intervals and keep only nodes which skip the intervals next to a set in the
P-point. This gives a condition which decides all elements of that set in the same way.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.FilterMiller

open TransitiveModel PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {A B : ℕ → Pre → Prop} {p q r : Pre}
  {o s t : Finset ℕ} {i : ℕ} {U : ZFSet.{u}}

section Ultrafilter

variable (hu : IsPPointIn V U) {X Y : Set ℕ}

include hu

/-- The ultrafilter contains each set of numbers in the model or its complement. -/
theorem st_dichotomy (hX : Real V X) : st X ∈ U ∨ st Xᶜ ∈ U := by
  rcases hu.dichotomy hX (st_subset X) with h | h
  · exact .inl h
  · right
    convert h using 1
    ext x
    rw [ZFSet.mem_sdiff, st, st, ZFSet.mem_sep, ZFSet.mem_sep]
    simp only [Set.mem_compl_iff]
    tauto

/-- The ultrafilter is closed under larger sets in the model. -/
theorem st_mono (hX : st X ∈ U) (hY : Real V Y) (h : X ⊆ Y) : st Y ∈ U :=
  hu.upward hX hY (st_subset Y) fun x hx ↦ by
    obtain ⟨a, ha, rfl⟩ := mem_st.mp hx
    exact en_mem_st.mpr (h ha)

/-- The ultrafilter is closed under intersections. -/
theorem st_inter (hX : st X ∈ U) (hY : st Y ∈ U) : st (X ∩ Y) ∈ U := by
  convert hu.inter hX hY using 1
  ext x
  rw [ZFSet.mem_inter, st, st, st, ZFSet.mem_sep, ZFSet.mem_sep, ZFSet.mem_sep]
  simp only [Set.mem_inter_iff]
  tauto

/-- The empty set is not in the ultrafilter. -/
theorem st_ne_empty : st (∅ : Set ℕ) ∉ U := fun h ↦ by
  obtain ⟨x, hx⟩ := hu.nonempty h
  obtain ⟨a, ha, -⟩ := mem_st.mp hx
  exact ha

/-- The ultrafilter contains all final segments. -/
theorem st_tail (m : ℕ) : st {a | m ≤ a} ∈ U := by
  have h := hu.tail hu.omega_mem (zfNat_mem_omega m)
  refine hu.upward h (STerm.real (by rdef)) (st_subset _) fun x hx ↦ ?_
  obtain ⟨hx, hxm⟩ := ZFSet.mem_sdiff.mp hx
  obtain ⟨a, rfl⟩ := mem_omega_iff.mp hx
  exact mem_st.mpr ⟨a, not_lt.mp fun h ↦ hxm (zfNat_mem_iff.mpr h), rfl⟩

/-- A definable family of members of a P-point has a pseudointersection in the P-point. -/
theorem st_pseudo {F : Finset ℕ → Set ℕ}
    (hF : DefinablePred V (fun ρ ↦ de ℕ (ρ 0) ∈ F (de (Finset ℕ) (ρ 1)))) (h : ∀ s, st (F s) ∈ U) :
    ∃ X, st X ∈ U ∧ ∀ s, ∃ k, ∀ i ∈ X, k ≤ i → i ∈ F s := by
  have hw : (ZFSet.omega : ZFSet.{u}) ∈ V := omega_mem
  have hd : Definable2 V (fun x y ↦ y = st (F (de (Finset ℕ) x))) := by
    have h0 : DefinablePred V (fun ρ ↦ de ℕ (ρ 0) ∈ F (de (Finset ℕ) (ρ 1))) := hF
    have h1 : DefinablePred V (fun ρ ↦ ∀ z ∈ V, z ∈ ρ 1 ↔ z ∈ (ZFSet.omega : ZFSet.{u}) ∧
        de ℕ z ∈ F (de (Finset ℕ) (ρ 0))) := by zfdef [h0]
    refine h1.of_iff fun ρ hρ ↦ ⟨fun h ↦ ?_, fun h z _ ↦ ?_⟩
    · ext z
      rw [st, ZFSet.mem_sep]
      exact ⟨fun hz ↦ (h z (trans (hρ 1) hz)).mp hz, fun hz ↦ (h z (trans hw hz.1)).mpr hz⟩
    · rw [h, st, ZFSet.mem_sep]
  obtain ⟨f, hf, hff, hfd, hfa⟩ := mkFuncIn_mem hw (fun x _ ↦ hu.mem_model (h _)) hd
  have hfi {x y : ZFSet.{u}} (hxy : ZFSet.pair x y ∈ f) : x ∈ ZFSet.omega ∧
      y = st (F (de (Finset ℕ) x)) := by
    have hx : x ∈ ZFSet.omega := hfd ▸ mem_dom.mpr ⟨y, hxy⟩
    exact ⟨hx, (apply_eq_of_mem hff hxy).symm.trans (hfa x hx)⟩
  have hfn : ZFSet.IsFunc ZFSet.omega U f := by
    refine ⟨fun z hz ↦ ?_, fun x hx ↦ ?_⟩
    · obtain ⟨x, y, rfl⟩ := hff.1 z hz
      obtain ⟨hx, rfl⟩ := hfi hz
      exact ZFSet.pair_mem_prod.mpr ⟨hx, h _⟩
    · obtain ⟨y, hy⟩ := mem_dom.mp (hfd.symm ▸ hx : x ∈ dom f)
      exact ⟨y, hy, fun z hz ↦ hff.2 _ _ _ hz hy⟩
  obtain ⟨Y, hY, hYF⟩ := hu.pseudo (ran_mem hf) (fun y hy ↦ by
    obtain ⟨x, hxy⟩ := mem_ran.mp hy
    exact (hfi hxy).2 ▸ h _) (hasInjectionIn_ran_of_func hw hf hfn)
  refine ⟨rd ℕ Y, ?_, fun s ↦ ?_⟩
  · convert hY using 1
    ext x
    rw [mem_st]
    refine ⟨fun ⟨a, ha, h⟩ ↦ h ▸ ha, fun hx ↦ ⟨de ℕ x, ?_, (en_de (hu.subset hY hx)).symm⟩⟩
    change en (de ℕ x) ∈ Y
    rwa [en_de (hu.subset hY hx)]
  · obtain ⟨y, hy⟩ := mem_dom.mp (hfd.symm ▸ en_mem_omega s : en s ∈ dom f)
    obtain ⟨n, hn, h⟩ := hYF y (mem_ran.mpr ⟨_, hy⟩)
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    refine ⟨n + 1, fun i hi hni ↦ ?_⟩
    have := h _ hi (zfNat_mem_iff.mpr hni)
    rw [(hfi hy).2, de_en] at this
    exact en_mem_st.mp this

end Ultrafilter

/-- The numbers whose property holds above all extensions of a node far from it. -/
def Late (A : ℕ → Pre → Prop) (q : Pre) (s : Finset ℕ) : Set ℕ :=
  {i | ∃ k, ∀ t ∈ q.S, Ext s t → t ≠ s → (∀ a ∈ t, a ∉ s → k ≤ a) → A i (above t q)}

/-- The set `Late A q s` is definable from `s`. -/
theorem Forced.late (hA : Forced V A) (hq : RealP V q) :
    DefinablePred V (fun ρ ↦ de ℕ (ρ 0) ∈ Late A q (de (Finset ℕ) (ρ 1))) := by
  have h1 : DefinablePred V (fun ρ ↦ A (de ℕ (ρ 2)) (above (de (Finset ℕ) (ρ 0)) q)) :=
    hA.defn.app_pre (.ofDef (.var 2)) (.above (.ofDef (.var 0)) (.const hq))
  have := hq.S
  have h2 : DefinablePred V (fun ρ ↦ ∃ k, ∀ t ∈ q.S, Ext (de (Finset ℕ) (ρ 1)) t →
      t ≠ de (Finset ℕ) (ρ 1) → (∀ a ∈ t, a ∉ de (Finset ℕ) (ρ 1) → k ≤ a) →
        A (de ℕ (ρ 0)) (above t q)) := by
    rdef [h1]
  exact h2

/-- The set `Late A q s` belongs to the model. -/
theorem Forced.late_real (hA : Forced V A) (hq : RealP V q) (s : Finset ℕ) :
    Real V (Late A q s) := by
  have h : STerm V (fun ρ ↦ Late A q (de (Finset ℕ) (ρ 0))) := hA.late hq
  have := h.real_of (ρ := fun _ ↦ en s) fun _ ↦ trans omega_mem (en_mem_omega s)
  rwa [de_en] at this

/-- The numbers with a property far from the stem are in the ultrafilter. -/
def Ready (U : ZFSet.{u}) (A : ℕ → Pre → Prop) (p : Pre) : Prop :=
  ∃ o, Cond p o ∧ st (Late A p o) ∈ U

/-- Being ready is definable. -/
theorem Forced.ready (hA : Forced V A) (hU : U ∈ V) : DefP V (Ready U A) := by
  have h1 : DefinablePred V (fun ρ ↦ A (de ℕ (ρ 2)) (above (de (Finset ℕ) (ρ 0)) (dp (ρ 4)))) :=
    hA.defn.app_pre (.ofDef (.var 2)) (.above (.ofDef (.var 0)) (.dp (.var 4)))
  have h2 : DefinablePred V (fun ρ ↦ de ℕ (ρ 0) ∈ Late A (dp (ρ 2)) (de (Finset ℕ) (ρ 1))) := by
    have : DefinablePred V (fun ρ ↦ ∃ k, ∀ t ∈ (dp (ρ 2)).S, Ext (de (Finset ℕ) (ρ 1)) t →
      t ≠ de (Finset ℕ) (ρ 1) → (∀ a ∈ t, a ∉ de (Finset ℕ) (ρ 1) → k ≤ a) →
        A (de ℕ (ρ 0)) (above t (dp (ρ 2)))) := by
      pdef [h1]
    exact this
  have h3 : DefinablePred V (fun ρ ↦ de ℕ (ρ 0) ∈ Late A (dp (ρ 3)) (de (Finset ℕ) (ρ 2))) :=
    (h2.reindex (fun | 0 => 0 | 1 => 2 | _ => 3)).of_iff fun _ _ ↦ Iff.rfl
  have h4 : DefinablePred V (fun ρ ↦ ∃ x ∈ U, ∀ z ∈ V, z ∈ x ↔ z ∈ (ZFSet.omega : ZFSet.{u}) ∧
      de ℕ z ∈ Late A (dp (ρ 1)) (de (Finset ℕ) (ρ 0))) := by zfdef [h3]
  have h5 : DefinablePred V (fun ρ ↦ st (Late A (dp (ρ 1)) (de (Finset ℕ) (ρ 0))) ∈ U) := by
    refine h4.of_iff fun ρ _ ↦ ⟨?_, fun h ↦ ⟨_, h, fun z _ ↦ by rw [st, ZFSet.mem_sep]⟩⟩
    rintro ⟨x, hx, h⟩
    convert hx using 1
    ext z
    rw [st, ZFSet.mem_sep]
    exact ⟨fun hz ↦ (h z (trans omega_mem hz.1)).mpr hz, fun hz ↦
      (h z (trans (trans hU hx) hz)).mp hz⟩
  unfold DefP Ready
  pdef [h5]

/-- Extensions with the same stem of a ready condition are ready. -/
theorem Ready.mono (h : Ready U A p) (hA : Forced V A) (hu : IsPPointIn V U) (hpo : Cond p o)
    (hq : RealP V q) (hqo : Cond q o) (hqp : Below' q p) : Ready U A q := by
  obtain ⟨o', ho', h⟩ := h
  obtain rfl := hpo.stem_unique ho'
  exact ⟨o, hqo, st_mono hu h (hA.late_real hq o) fun i ⟨k, hk⟩ ↦
    ⟨k, fun t ht h1 h2 h3 ↦ hA.mono (hk t (hqp.sub ht) h1 h2 h3) (above_mono hqp t)⟩⟩

/-- If the part of a condition above a node is ready, then the numbers settled far from the node
are in the ultrafilter. -/
theorem Ready.late (h : Ready U A (above s q)) (hA : Forced V A) (hu : IsPPointIn V U)
    (hq : RealP V q) (hqo : Cond q o) (hs : s ∈ q.S) : st (Late A q s) ∈ U := by
  obtain ⟨o', ho', h⟩ := h
  obtain rfl := (hqo.above hs).stem_unique ho'
  refine st_mono hu h (hA.late_real hq s) fun i ⟨k, hk⟩ ↦ ⟨k, fun t ht h1 h2 h3 ↦ ?_⟩
  refine hA.mono (hk t ⟨ht, h1⟩ h1 h2 h3) ⟨.of_subset fun z hz ↦ ?_, fun x hx ↦ ?_⟩
  · exact ⟨⟨hz.1, hz.2.anti h1.1⟩, hz.2⟩
  · exact ⟨⟨hx.1, h1.trans hx.2⟩, hx.2⟩

/-- Every condition has an extension with the same stem which is ready for one of two properties
which are together dense. -/
theorem exists_ready (hA : Forced V A) (hB : Forced V B) (hAB : Total V A B)
    (hu : IsPPointIn V U) (hp : RealP V p) (hpo : Cond p o) :
    ∃ q, RealP V q ∧ Cond q o ∧ Below' q p ∧ (Ready U A q ∨ Ready U B q) := by
  have h𝒳 : DefP V (fun p ↦ Cond p o) := by unfold DefP; pdef
  have hR : DefinablePred V (fun ρ ↦ Below' (dp (ρ 2)) (dp (ρ 1)) ∧
      (A (de ℕ (ρ 0)) (dp (ρ 2)) ∨ B (de ℕ (ρ 0)) (dp (ρ 2)))) := by
    have h1 := hA.defn.app (.ofDef (.var 0)) 2
    have h2 := hB.defn.app (.ofDef (.var 0)) 2
    pdef [h1, h2]
  obtain ⟨P, h0, hP, hstep, hPt⟩ := exists_seq h𝒳 (R := fun i p q ↦ Below' q p ∧ (A i q ∨ B i q))
    hR hp hpo fun i p hp hpo ↦ by
      obtain ⟨q, h1, h2, h3, h4⟩ := exists_pure hA hB hAB i hp hpo
      exact ⟨q, h1, h2, h3, h4⟩
  obtain ⟨q, hq, hqo, hqP, hd⟩ := exists_diagonal hPt (fun n ↦ (hP n).2) fun n ↦ (hstep n).1
  have hX : Real V {i | A i (P (i + 1))} :=
    STerm.real (hA.defn.app_pre (.ofDef (.var 0)) (PTerm.at hPt (.succ (.ofDef (.var 0)))))
  have key {A : ℕ → Pre → Prop} (hA : Forced V A) {X : Set ℕ} (hX : st X ∈ U)
      (h : ∀ i ∈ X, A i (P (i + 1))) : Ready U A q := by
    refine ⟨o, hqo, st_mono hu hX (hA.late_real hq o) fun i hi ↦ ?_⟩
    obtain ⟨k, hk⟩ := hd (i + 1)
    exact ⟨k, fun t ht _ h1 h2 ↦ hA.mono (h i hi) (hk t ht h1 h2)⟩
  refine ⟨q, hq, hqo, h0 ▸ hqP, ?_⟩
  rcases st_dichotomy hu hX with h | h
  · exact .inl (key hA h fun i hi ↦ hi)
  · exact .inr (key hB h fun i hi ↦ (hstep i).2.resolve_left hi)

end TopologyByExample.Forcing.FilterMiller
