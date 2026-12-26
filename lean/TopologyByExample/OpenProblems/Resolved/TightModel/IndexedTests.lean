/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Simultaneous

/-!
# Reflection of tests indexed by the nodes of the tree

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TightIteration

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {A B C L f κ σ τ r p q i j X Y : ZFSet.{u}} {G : Set ZFSet.{u}}

open StageReflection TreePromises LevelSelection CoherentTree

variable {T α β γ δ Ω μ a b d e t u x y z l g D S R : ZFSet.{u}}
  {I : CSIterSpec M (aleph2In M.carrier)} {W : Set ZFSet.{u}} [TransitiveModel W]
  {hg : FinalGeneric I G} {H : Set ZFSet.{u}}

variable {U U' : ZFSet.{u} → Prop} {Q : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
  {m n w : ZFSet.{u}}

open IncidenceTable

/-- A sequence all of whose terms are the given ordinal. -/
theorem constant (hk : κ ∈ V) (ha : a ∈ κ) :
    ∃ f ∈ V, ZFSet.IsFunc ZFSet.omega κ f ∧ ∀ n ∈ ZFSet.omega, ZFSet.pair n a ∈ f := by
  have hm := trans hk ha
  obtain ⟨f, hf, h, he⟩ := exists_selector_of_definable omega_mem hk
    (P := fun _ x ↦ x = a) (by zfdef) (fun _ _ ↦ ⟨_, ha, rfl⟩)
  exact ⟨f, hf, h, fun n hn ↦ he n hn ▸ edge h hn⟩

namespace Campaign

variable (c : Campaign hg T)
include c

/-- Use the first coordinate for the index of the parameter, and
the remaining coordinates for a countable sequence of ordinals. -/
theorem answers (hx : Sized (M.extend _ hg).carrier 1 X)
    (hq : Definable3 (M.extend _ hg).carrier Q) : Reflectable hg (Answers hg X Q) := by
  let W := (M.extend _ hg).carrier
  have hs : M.carrier ⊆ W := subset_genericExtension _ hg.one_mem
  have hk : aleph2In M.carrier ∈ W := hs aleph2In_mem
  have ho : aleph1In M.carrier ∈ W := hs aleph1In_mem
  have hi : HasInjectionIn W X (aleph1In M.carrier) := c.one ▸ hx.inj
  obtain ⟨j, hj, hj'⟩ := hi
  obtain ⟨m, hm, hm'⟩ := hasInjectionIn_omega_prod_omega (M := M.carrier)
  have hp := def_packed (hs hm) hk
  let R (x y : ZFSet.{u}) := ∃ f ∈ sequences hg, ∃ t ∈ X, ∃ a ∈ aleph1In M.carrier,
    ZFSet.pair t a ∈ j ∧ Packed m (aleph2In M.carrier) x a f ∧ Q f t y
  have hx' := hx.mem
  have hseq := sequences_mem hg
  have hr : Definable2 W R := by
    unfold R
    zfdef [hp, hq]
  have h : Reflectable hg (fun δ ↦ Reflects hg δ (StageReflection.Supplies hg R)) :=
    ⟨_, supplies hg c.ch c.pic hr, fun _ h ↦ h⟩
  refine (h.and (reflect_above hg aleph1In_mem_aleph2In)).imp ?_
  rintro δ ⟨hd, ho⟩ f hf t ht hy
  have hsδ := hd.high.1.1.isTransitive _ ho
  have hN := ground_subset hg hd.index
  have hdN := hN (trans aleph2In_mem hd.index)
  have ha := apply_mem_codomain hj'.1 ht
  obtain ⟨x, hx, hxf, hpack⟩ := encode (hN hm) hm' hdN (hsδ ha)
    (fun _ h ↦ hsδ (omega_subset_aleph1In h)) omega_mem isCountableIn_omega
    (fun h ↦ ZFSet.notMem_empty _ (h ▸ ZFSet.omega_zero)) hf.choose_spec.1 hf.choose_spec.2
  have hx' : AtStage hg δ x := ⟨hd.index, hx, hxf⟩
  have hsub := isOrdinal_aleph2In.isTransitive _ hd.index
  have hp' : Packed m (aleph2In M.carrier) x (apply j t) f := by
    refine ⟨hpack.1, fun z hz ↦ ?_, fun a _ b _ h ↦ ?_⟩
    · obtain ⟨i, hi, b, hb, he⟩ := hpack.2.1 _ hz
      exact ⟨i, hsub hi, b, hsub hb, he⟩
    obtain ⟨n, hn, hi, hb⟩ := h
    exact hpack.2.2 _ (hi.bound hxf) _ (hb.bound hxf) ⟨n, hn, hi, hb⟩
  obtain ⟨y, hy, hq⟩ := hy
  obtain ⟨z, hz, g, _, s, hs, b, hb, hsb, hp'', hq'⟩ :=
    hd.witness c.pic.proper hx' ⟨y, hy, f, hf.last, t, ht, _, ha, edge hj'.1 ht, hp', hq⟩
  obtain ⟨rfl, rfl⟩ := hpack.unique hp'' hm' hxf hsub
  obtain rfl := hj'.2 _ ht _ hs _ ha (edge hj'.1 ht) hsb
  exact ⟨_, hz, hq'⟩

/-- The output can be a single ordinal. -/
theorem ord_answers (hx : Sized (M.extend _ hg).carrier 1 X)
    (hq : Definable3 (M.extend _ hg).carrier Q) : Reflectable hg (OrdAnswers hg X Q) := by
  have hk : aleph2In M.carrier ∈ (M.extend _ hg).carrier :=
    subset_genericExtension _ hg.one_mem aleph2In_mem
  let R (f t y : ZFSet.{u}) := ∃ a ∈ aleph2In M.carrier, ZFSet.pair ∅ a ∈ y ∧ Q f t a
  have hd : Definable3 (M.extend _ hg).carrier R := by unfold R; zfdef [hq]
  refine (c.answers hx hd).imp ?_
  rintro δ h f hf t ht ⟨a, ha, hq⟩
  obtain ⟨y, hm, hy, he⟩ := constant hk ha
  obtain ⟨z, ⟨_, _, hz⟩, b, _, hb, hr⟩ := h f hf t ht
    ⟨y, (mem_funsIn omega_mem hk).mpr ⟨hm, hy⟩, a, ha, he _ ZFSet.omega_zero, hq⟩
  exact ⟨b, (ZFSet.pair_mem_prod.mp (hz.1 hb)).2, hr⟩

end Campaign

end TopologyByExample.Forcing.TightIteration
