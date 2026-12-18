/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.ArcConnectedness
import all TopologyByExample.Spaces.ChenDcpo
public import TopologyByExample.Spaces.ChenTopology
import all TopologyByExample.Spaces.ChenTopology

/-!
# Positive heights obstruct injective paths in Chen's dcpo

If a path visits a positive height, we can select a continuum-sized
set of parameters whose image masks all fit inside a single larger mask.
Their images have a positive lower bound, so there are fewer than continuum many.

Written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

public noncomputable section
open Set Filter
open Cardinal hiding univ
open scoped unitInterval Topology
namespace TopologyByExample.ChenDcpo

open Chen

private theorem small_cone {p : ChenDcpo} (hp : 0 < p.val.h)
    {g : (ℕ → Bool) → ChenDcpo} (hg : ∀ s, p ≤ g s) : ¬ Function.Injective g := by
  intro hinj
  obtain ⟨a, n, ha⟩ := p.mem.resolve_left hp.ne'
  have h (s : ℕ → Bool) : ∃ i : Iic a × ℕ, (g s).val = selection.choose i.1.val i.2 := by
    have hle : p.val ≤ (g s).val := hg s
    obtain ⟨b, m, hb⟩ := (g s).mem.resolve_left (hp.trans_le hle.1).ne'
    rw [ha, hb] at hle
    rw [ha] at hp
    exact ⟨(⟨b, selection.choose_spec.rank a b n m hp hle⟩, m), hb⟩
  choose i hi using h
  have hi' : Function.Injective i := by
    intro s r e
    apply hinj
    apply ChenDcpo.ext
    rw [hi s, hi r, e]
  have hlt : #(ℕ → Bool) < κ := by
    refine (mk_le_of_injective hi').trans_lt ?_
    simp only [mk_prod, mk_nat, lift_id]
    exact Cardinal.mul_lt_of_lt large_κ.le (closed_initial a) large_κ
  obtain ⟨S, _, hs⟩ := chosen
  have ht : κ ≤ #(ℕ → ℕ) := by
    rw [← hs]
    choose e he using fun j ↦ Countable.exists_injective_nat (Finset (Letter j))
    apply mk_le_of_injective (f := fun x : S ↦ fun j ↦ e j (x.val j))
    intro x y hxy
    exact Subtype.ext (funext fun j ↦ he j (congrFun hxy j))
  simpa only [mk_arrow, lift_id, mk_nat, mk_bool, two_power_aleph0,
    aleph0_power_aleph0, lt_self_iff_false] using hlt.trans_le ht

private abbrev Patch (U : Set I) :=
  {V : Set I // IsOpen V ∧ V.Nonempty ∧ V ⊆ U}

private theorem divide {U : Set I} (V : Patch U) :
    ∃ W : Bool → Patch U, (∀ b, closure (W b).val ⊆ V.val) ∧
      Disjoint (closure (W false).val) (closure (W true).val) := by
  obtain ⟨x, hx⟩ := V.property.2.1
  have hn : ∃ y ∈ V.val, x ≠ y := by
    by_contra! h
    have he : V.val = {x} :=
      Subset.antisymm (fun y hy ↦ (h y hy).symm) (singleton_subset_iff.mpr hx)
    exact not_isOpen_singleton x (he ▸ V.property.1)
  obtain ⟨y, hy, hxy⟩ := hn
  obtain ⟨A, B, hA, hB, hxA, hyB, hd⟩ := t2_separation hxy
  obtain ⟨P, hP, hxP, hPA, _⟩ := exists_open_between_and_isCompact_closure
    isCompact_singleton (hA.inter V.property.1) (singleton_subset_iff.mpr ⟨hxA, hx⟩)
  obtain ⟨Q, hQ, hyQ, hQB, _⟩ := exists_open_between_and_isCompact_closure
    isCompact_singleton (hB.inter V.property.1) (singleton_subset_iff.mpr ⟨hyB, hy⟩)
  let L : Patch U := ⟨P, hP, ⟨x, hxP rfl⟩, fun _ h ↦
    V.property.2.2 (hPA (subset_closure h)).2⟩
  let R : Patch U := ⟨Q, hQ, ⟨y, hyQ rfl⟩, fun _ h ↦
    V.property.2.2 (hQB (subset_closure h)).2⟩
  refine ⟨fun b ↦ if b then R else L, ?_, hd.mono (hPA.trans inter_subset_left)
    (hQB.trans inter_subset_left)⟩
  rintro (_ | _)
  · exact hPA.trans inter_subset_right
  · exact hQB.trans inter_subset_right

private def pref (s : ℕ → Bool) : ℕ → List Bool
  | 0 => []
  | k + 1 => s k :: pref s k

private theorem pref_len (s : ℕ → Bool) (k : ℕ) : (pref s k).length = k := by
  induction k <;> simp_all [pref]

private def level : ℕ → Finset (List Bool)
  | 0 => {[]}
  | k + 1 => (Finset.univ ×ˢ level k).image fun p : Bool × List Bool ↦ p.1 :: p.2

private theorem pref_mem (s : ℕ → Bool) (k : ℕ) : pref s k ∈ level k := by
  induction k with
  | zero => simp [pref, level]
  | succ k ih =>
    exact Finset.mem_image.mpr ⟨(s k, pref s k), Finset.mem_product.mpr
      ⟨Finset.mem_univ _, ih⟩, rfl⟩

private theorem level_card (k : ℕ) : (level k).card ≤ 2 ^ k := by
  induction k with
  | zero => simp [level]
  | succ k ih =>
    rw [level, pow_succ']
    refine Finset.card_image_le.trans ?_
    rw [Finset.card_product]
    simpa using Nat.mul_le_mul_left 2 ih

/-- A shrinking rule on open sets can be enforced at every level of a binary tree. -/
private theorem branches {U : Set I} (root : Patch U) (shrink : ℕ → Patch U → Patch U)
    (hs : ∀ k V, (shrink k V).val ⊆ V.val) :
    ∃ (T : List Bool → Patch U) (g : (ℕ → Bool) → I), Function.Injective g ∧
      ∀ s k, g s ∈ (shrink k (T (pref s k))).val := by
  choose W hW hd using fun V : Patch U ↦ divide V
  let T : List Bool → Patch U :=
    List.rec root fun b v V ↦ W (shrink v.length V) b
  have step (s : ℕ → Bool) (k : ℕ) :
      T (pref s (k + 1)) = W (shrink k (T (pref s k))) (s k) := by
    change W (shrink (pref s k).length (T (pref s k))) (s k) = _
    rw [pref_len]
  let F := fun s k ↦ closure (T (pref s k)).val
  have sub (s : ℕ → Bool) (k : ℕ) : F s (k + 1) ⊆ (shrink k (T (pref s k))).val := by
    unfold F
    rw [step]
    exact hW _ _
  have nonempty (s : ℕ → Bool) : (⋂ k, F s k).Nonempty := by
    apply IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
    · exact fun k ↦ (sub s k).trans ((hs _ _).trans subset_closure)
    · exact fun k ↦ (T (pref s k)).property.2.1.mono subset_closure
    · exact isClosed_closure.isCompact
    · exact fun _ ↦ isClosed_closure
  choose g hg using nonempty
  have mem (s : ℕ → Bool) (k : ℕ) : g s ∈ F s k := mem_iInter.mp (hg s) k
  refine ⟨T, g, ?_, fun s k ↦ sub s k (mem s (k + 1))⟩
  intro s r e
  have eq (k : ℕ) : pref s k = pref r k := by
    induction k with
    | zero => rfl
    | succ k ih =>
      have a := mem s (k + 1)
      have b := mem r (k + 1)
      unfold F at a b
      rw [step, e, ih] at a
      rw [step] at b
      change s k :: pref s k = r k :: pref r k
      rw [ih]
      have dis := Set.disjoint_left.mp (hd (shrink k (T (pref r k))))
      cases h : s k <;> cases h' : r k <;> rw [h] at a <;> rw [h'] at b
      · exact (dis a b).elim
      · exact (dis b a).elim
  funext k
  exact (List.cons.inj (show s k :: pref s k = r k :: pref r k from eq (k + 1))).1

/-- Every continuous map from the interval that visits a positive height identifies two
distinct parameters. Freezing one length-`m` block of mask coordinates per generation
bounds the union of all branch masks by the capacity at a smaller positive height. -/
theorem not_injective_of_positive {f : I → ChenDcpo} (hf : Continuous f)
    {x : I} (hx : 0 < (f x).val.h) : ¬ Function.Injective f := by
  obtain ⟨t, ht, htx⟩ := exists_between hx
  obtain ⟨u, hu, hut⟩ := exists_between ht
  have ht1 := (htx.trans (f x).val.high).le
  obtain ⟨m, hm, hgap⟩ := gap hut ht1
  let U := {y : I | t < (f y).val.h}
  have ho : IsOpen U := by
    have ho' : IsOpen {z : ChenDcpo | t < z.val.h} := fun _ hz ↦
      ⟨t, hz, 0, fun _ hy ↦ hy.1⟩
    exact ho'.preimage hf
  let pick (V : Patch U) := V.property.2.1.choose
  have mem (V : Patch U) : pick V ∈ V.val := V.property.2.1.choose_spec
  have high (V : Patch U) : t < (f (pick V)).val.h := V.property.2.2 (mem V)
  let A := fun V ↦ (f (pick V)).val.A
  let shrink (k : ℕ) (V : Patch U) : Patch U :=
    ⟨V.val ∩ f ⁻¹' cyl t (A V) ((k + 1) * m),
      V.property.1.inter ((open_cyl _ _ _).preimage hf),
      ⟨pick V, mem V, high V, fun _ _ ↦ Finset.Subset.refl _⟩,
      inter_subset_left.trans V.property.2.2⟩
  obtain ⟨T, g, hg, hg'⟩ := branches (U := U) ⟨U, ho, ⟨x, htx⟩, Subset.rfl⟩
    shrink (fun _ _ ↦ inter_subset_left)
  let B : Mask := fun j ↦ (level (j / m)).biUnion fun v ↦ A (T v) j
  have hB : Fits u B := by
    intro j
    refine lt_of_lt_of_le (union_lt (fun v ↦ A (T v) j) (cap_pos t j)
      (by positivity : 0 < 2 ^ (j / m)) (level_card _) ?_) (hgap j)
    exact fun v _ ↦ ((f (pick (T v))).val.fits (ht.trans (high _)) j).trans_le
      (cap_anti (high _).le j)
  obtain ⟨q, hq, hqu⟩ := exists_rat_btwn hu
  obtain ⟨p, hp, hpB, _⟩ := realize 0 hq hqu (hut.le.trans ht1) hB
  intro hinj
  refine small_cone (p := p) (hp.symm ▸ hq) (g := f ∘ g) ?_ (hinj.comp hg)
  intro s
  have hgt : t < (f (g s)).val.h := (hg' s 0).2.1
  refine ⟨hp.le.trans (hqu.trans (hut.trans hgt)).le, fun j ↦ ?_⟩
  apply Finset.Subset.trans _ (hpB j)
  intro a ha
  exact Finset.mem_biUnion.mpr ⟨_, pref_mem s (j / m), (hg' s (j / m)).2.2 j
    ((Nat.div_lt_iff_lt_mul hm).mp (Nat.lt_succ_self _)) ha⟩

/-- Injective paths cannot join a positive point to a higher point. -/
theorem not_injectivelyPathConnected : ¬ InjectivelyPathConnectedSpace ChenDcpo := by
  intro h
  obtain ⟨x, hx, _⟩ := high_point 0 0 zero_lt_one
  obtain ⟨y, hy, _⟩ := high_point 0 _ x.val.high
  have hne : x ≠ y := fun he ↦ hy.ne (congrArg (fun z : ChenDcpo ↦ z.val.h) he)
  obtain ⟨p, hp⟩ := h.exists_injective_path x y hne
  exact not_injective_of_positive p.continuous (x := 0) (by rwa [p.source]) hp

/-- Every neighbourhood of a positive point contains a strictly higher point. -/
theorem not_locallyInjectivelyPathConnected :
    ¬ LocallyInjectivelyPathConnectedSpace ChenDcpo := by
  intro h
  obtain ⟨x, hx, _⟩ := high_point 0 0 zero_lt_one
  obtain ⟨V, ho, hV, _, hv⟩ := h.exists_open x univ isOpen_univ trivial
  obtain ⟨t, ht, n, hn⟩ := ho x hV
  obtain ⟨y, hy, he⟩ := high_point n _ x.val.high
  have hyV : y ∈ V := hn ⟨ht.trans hy, fun j hj ↦ by simp [he j hj]⟩
  have hne : (⟨x,hV⟩ : V) ≠ ⟨y,hyV⟩ := fun e ↦
    hy.ne (congrArg (fun z : V ↦ z.val.val.h) e)
  obtain ⟨p, hp⟩ := hv.exists_injective_path _ _ hne
  apply not_injective_of_positive (continuous_subtypeVal.comp p.continuous)
    (x := 0) _ (Subtype.val_injective.comp hp)
  simpa only [Function.comp_apply, p.source] using hx

end TopologyByExample.ChenDcpo
