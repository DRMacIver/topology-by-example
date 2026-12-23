/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.BooleanPreparation.Schedule
public import TopologyByExample.Wip.BooleanPreparation.Restriction
public import TopologyByExample.Wip.BooleanPreparation.Slaloms
public import TopologyByExample.Wip.BooleanThinning.Size
public import TopologyByExample.Forcing.Boolean.CCC

/-!
# Countable supports of names in a finite-support iteration

Each Boolean value is the join of countably many principal values in a
ccc completion. Taking the union of the finite supports of those conditions
gives a countable set. The descent conclusion works for every window containing
this set, so only the two regularities are needed to bound a short family
inside a rectangle.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

namespace Preparation

open Cardinal Thinning

namespace Engine

variable {I L : Type u} [Zero L] {d : Layout I}

private theorem value_support (E : Engine d L) (s : Window d) (hc : BooleanCCC (E.Val s))
    (a : E.Val s) :
    ∃ f : Set I, f.Countable ∧ f ⊆ s ∧
      ∀ (v : Window d) (h : v ≤ s), f ⊆ v → ∃ b : E.Val v, E.emb h b = a := by
  let A := Set.range (E.basic s) ∩ Set.Iic a
  have hsup : sSup A = a := by
    refine le_antisymm (sSup_le fun _ hb => hb.2) ?_
    conv_lhs => rw [← RO.iSup_principal a]
    exact iSup_le fun p => iSup_le fun hp =>
      le_sSup ⟨Set.mem_range_self p, RO.principal_le_iff.mpr hp⟩
  obtain ⟨t, ht, hct, heq⟩ := hc.countable_sSup A
  choose p hp using fun x : t => (ht x.property).1
  have := hct.to_subtype
  refine ⟨(⋃ x : t, (p x).supp) ∩ s,
    (Set.countable_iUnion fun x => (p x).supp_finite.countable).mono Set.inter_subset_left,
    Set.inter_subset_right, fun v h hv => ⟨⨆ x : t, E.basic v (p x), ?_⟩⟩
  have hkeep (x : t) : E.basic s ((p x).keep v) = E.basic s (p x) := by
    refine le_antisymm (Le.basic (le_of_part ?_)) (Le.basic (le_keep _ _))
    exact fun i hi hn => Assignment.keep_in _ (hv ⟨Set.mem_iUnion.mpr ⟨x, hn⟩, hi⟩)
  rw [map_iSup, ← hsup, heq, sSup_eq_iSup']
  exact iSup_congr fun x => by rw [emb_basic, hkeep, hp]

/-- Simultaneous support inside the original window for a countable array. -/
theorem sparse (E : Engine d L) (s : Window d) (hc : BooleanCCC (E.Val s))
    (φ : ℕ → ℕ → E.Val s) :
    ∃ f : Set I, f.Countable ∧ f ⊆ s ∧ ∀ (v : Window d) (h : v ≤ s), f ⊆ v →
      ∃ ψ : ℕ → ℕ → E.Val v, ∀ n k, E.emb h (ψ n k) = φ n k := by
  choose f hcount hs hf using fun n k => E.value_support s hc (φ n k)
  refine ⟨⋃ n, ⋃ k, f n k, Set.countable_iUnion fun n => Set.countable_iUnion (hcount n),
    Set.iUnion_subset fun n => Set.iUnion_subset (hs n), fun v h hv => ?_⟩
  choose a ha using fun n k => hf n k v h
    (fun _ hi => hv (Set.mem_iUnion.mpr ⟨n, Set.mem_iUnion.mpr ⟨k, hi⟩⟩))
  exact ⟨a, ha⟩

/-- A countable support suffices simultaneously for all coordinate partitions. -/
theorem support_within (E : Engine d L) (s : Window d) (hc : BooleanCCC (E.Val s))
    (x : RealName (E.Val s)) :
    ∃ f : Set I, f.Countable ∧ f ⊆ s ∧ ∀ (v : Window d) (h : v ≤ s), f ⊆ v →
      ∃ y : RealName (E.Val v), mapReal (E.emb h) y = x := by
  obtain ⟨f, hcount, hs, hf⟩ := E.sparse s hc fun n k => (x n).val k
  refine ⟨f, hcount, hs, fun v h hv => ?_⟩
  obtain ⟨a, ha⟩ := hf v h hv
  have ht (n : ℕ) : (⨆ k, a n k) = ⊤ := by
    apply E.emb_injective h
    simp only [map_iSup, ha, NatName.total, map_top]
  have hd (n : ℕ) : Pairwise fun i j => Disjoint (a n i) (a n j) := by
    intro i j hij
    apply disjoint_iff.mpr
    apply E.emb_injective h
    rw [map_inf, ha, ha, disjoint_iff.mp ((x n).disjoint hij), map_bot]
  refine ⟨fun n => ⟨a n, ht n, hd n⟩, ?_⟩
  funext n
  exact NatName.ext (funext (ha n))

/-- A slalom with a width bound descends with the same bound. -/
theorem sparse_narrow (E : Engine d L) (s : Window d) (hc : BooleanCCC (E.Val s))
    (φ : ℕ → ℕ → E.Val s) {m : ℕ} (hφ : Narrow φ m) :
    ∃ f : Set I, f.Countable ∧ f ⊆ s ∧ ∀ (v : Window d) (h : v ≤ s), f ⊆ v →
      ∃ ψ : ℕ → ℕ → E.Val v, Narrow ψ m ∧ (fun n k => E.emb h (ψ n k)) = φ := by
  obtain ⟨f, hcount, hs, hf⟩ := E.sparse s hc φ
  refine ⟨f, hcount, hs, fun v h hv => ?_⟩
  obtain ⟨a, ha⟩ := hf v h hv
  refine ⟨a, ?_, funext fun n => funext (ha n)⟩
  intro n t ht
  apply E.emb_injective h
  simp only [map_iInf, ha, hφ n t ht, map_bot]

variable {α β : Cardinal.{u}} {D : Schedule I α.ord.ToType β.ord.ToType}
  (E : Engine D.layout L) (hc : BooleanCCC (E.Val ⊤))
  (ha : α.IsRegular) (hua : ℵ₀ < α) (hb : β.IsRegular) (hab : α ≤ β)

include hc ha hua hb hab

/-- Every small family of names is already available in a bounded rectangle. -/
theorem bound_support (s : Set (RealName (E.Val ⊤))) (hs : #s < α) :
    ∃ a r, ∃ (t : Set (RealName (E.Val (D.box a r)))), #t ≤ #s ∧
      s ⊆ mapReal (E.emb (show D.box a r ≤ ⊤ from le_top)) '' t := by
  choose f hcount _ hf using fun x : s => E.support_within ⊤ hc x.val
  let u := ⋃ x, f x
  have hsmall : #u < α := by
    refine lt_of_le_of_lt (Size.indexed (le_max_left ℵ₀ (#s)) (le_max_right _ _)
      (fun x => (hcount x).le_aleph0.trans (le_max_left _ _))) (max_lt hua hs)
  obtain ⟨a, hage⟩ := Size.upper ha hsmall fun i : u => D.age i
  obtain ⟨r, hrow⟩ := Size.upper hb (hsmall.trans_le hab) fun i : u => D.row i
  have hsub (x : s) : f x ⊆ D.box a r := by
    intro i hi
    have hi' : i ∈ u := Set.mem_iUnion.mpr ⟨x, hi⟩
    exact ⟨hage ⟨i, hi'⟩, (hrow ⟨i, hi'⟩).le⟩
  choose y hy using fun x : s => hf x _ le_top (hsub x)
  exact ⟨a, r, Set.range y, mk_range_le, fun x hx =>
    ⟨y ⟨x, hx⟩, Set.mem_range_self _, hy ⟨x, hx⟩⟩⟩

/-- A single name is available strictly before some round and strictly below some row. -/
theorem singleton_support (x : RealName (E.Val ⊤)) :
    ∃ a r, ∃ (y : RealName (E.Val (D.early a))) (z : RealName (E.Val (D.left r))),
      mapReal (E.emb le_top) y = x ∧ mapReal (E.emb le_top) z = x := by
  obtain ⟨f, hf, _, he⟩ := E.support_within ⊤ hc x
  have hsmall := hf.le_aleph0.trans_lt hua
  obtain ⟨a, hage⟩ := Size.upper ha hsmall fun i : f => D.age i
  obtain ⟨r, hrow⟩ := Size.upper hb (hsmall.trans_le hab) fun i : f => D.row i
  obtain ⟨y, hy⟩ := he (D.early a) le_top fun i hi => hage ⟨i, hi⟩
  obtain ⟨z, hz⟩ := he (D.left r) le_top fun i hi => hrow ⟨i, hi⟩
  exact ⟨a, r, y, z, hy, hz⟩

end Engine

end Preparation

end TopologyByExample.Forcing
