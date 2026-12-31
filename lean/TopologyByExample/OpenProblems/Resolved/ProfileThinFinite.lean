/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
import all TopologyByExample.OpenProblems.Resolved.ProfileThinStates
import Mathlib.Tactic

/-!
# Two-thin subsets of the tagged permutation group

Put at most two rows per block on each sheet. Require finite triple
intersections of the supports of distinct sheets. These conditions
ensure two-thinness. For a fixed pair of group labels the tag, row and
block tests give a finite rectangle of exceptions.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.ThinTransfer

open QagtPartQ3 Cardinal

/-- A two-thinness criterion with just two translations at a time. -/
public theorem two_of_pair {G : Type} [Group G] (T : Set G)
    (h : ∀ f g : G, ∀ᶠ x in cofinite, x ∈ T → f * x ∈ T → g * x ∈ T →
      f * x = x ∨ g * x = x ∨ f * x = g * x) :
    IsMThinFinitary (finitaryGroupCoarse G) 2 T := by
  classical
  rintro E ⟨F, hF⟩
  have hev : ∀ᶠ x in cofinite, ∀ f ∈ F, ∀ g ∈ F, x ∈ T → f * x ∈ T → g * x ∈ T →
      f * x = x ∨ g * x = x ∨ f * x = g * x :=
    F.eventually_all.mpr fun f _ => F.eventually_all.mpr fun g _ => h f g
  have hb := eventually_cofinite.mp hev
  refine ⟨hb.toFinset, fun x hx hout => ?_⟩
  rw [Finite.mem_toFinset, mem_ofPred, not_not] at hout
  obtain ⟨z, hz⟩ : ∃ z, {y ∈ T | (x, y) ∈ E} ⊆ {x, z} := by
    by_cases hex : ∃ f ∈ F, f * x ∈ T ∧ f * x ≠ x
    · obtain ⟨f, hf, hfx, hn⟩ := hex
      refine ⟨f * x, ?_⟩
      rintro y ⟨hy, he⟩
      obtain ⟨g, hg, eq⟩ := hF he
      change y = g * x at eq
      subst y
      exact ((hout f hf g hg hx hfx hy).resolve_left hn).imp_right Eq.symm
    · refine ⟨x, ?_⟩
      rintro y ⟨hy, he⟩
      obtain ⟨g, hg, eq⟩ := hF he
      change y = g * x at eq
      subst y
      exact Or.inl (by_contra fun hn => hex ⟨g, hg, hy, hn⟩)
  have hf := (finite_singleton z).insert x
  exact ⟨hf.subset hz, (ncard_le_ncard hz hf).trans
    ((ncard_insert_le x {z}).trans (by simp))⟩

noncomputable section

def sheets (P : Tag → Set ℕ) : Set carrier :=
  {x | ∃ a r, r.1 ∈ P a ∧ x = node a r}

theorem bounds (d : carrier) : ∃ (B : Set Tag) (D : Set Row), B.Finite ∧ D.Finite ∧
    ∀ a b u v, d * node a u = node b v →
      (a ≠ b → a ∈ B ∧ b ∈ B) ∧ (u ≠ v → u ∈ D) ∧ (block a u ≠ block a v → a ∈ B) := by
  by_cases h : ∃ (a b : Tag) (u v : Row), d * node a u = node b v
  · obtain ⟨i, j, p, q, he⟩ := h
    refine ⟨{i,j}, {p,q}, by simp, by simp, ?_⟩
    intro a b u v hd
    have eq : point b v / point a u = point j q / point i p :=
      congrArg Subtype.val (((eq_div_iff_mul_eq'.mpr hd).symm.trans (eq_div_iff_mul_eq'.mpr he)))
    refine ⟨fun hab => ⟨?_, ?_⟩, fun huv => ?_, fun huv => ?_⟩
    · have ht := (tag_iff (b := b) (a := a) (v := v) (u := u) a).mpr ⟨Or.inl rfl, hab⟩
      rw [eq] at ht
      exact ((tag_iff a).mp ht).1
    · have ht := (tag_iff (b := b) (a := a) (v := v) (u := u) b).mpr ⟨Or.inr rfl, hab⟩
      rw [eq] at ht
      exact ((tag_iff b).mp ht).1
    · have ht := (row_iff (b := b) (a := a) (v := v) u).mpr ⟨Or.inl rfl, huv⟩
      rw [eq] at ht
      exact ((row_iff u).mp ht).1
    · have ht := (block_iff (b := b) (a := a) (v := v) (u := u) a (block a u)).mpr
        ⟨rfl, Or.inl rfl, huv⟩
      rw [eq] at ht
      exact Or.inl ((block_iff a (block a u)).mp ht).1
  · exact ⟨∅, ∅, finite_empty, finite_empty, fun a b u v e => (h ⟨a, b, u, v, e⟩).elim⟩

theorem small_block {a : Tag} {u v w : Row} (hv : block a u = block a v)
    (hw : block a u = block a w) : v = u ∨ w = u ∨ v = w := by
  simp only [block, Prod.mk.injEq, decide_eq_decide] at hv hw
  by_cases hu : u.2 = lone a
  · exact Or.inl (Prod.ext hv.1.symm ((hv.2.mp hu).trans hu.symm))
  have hu' := mt hv.2.mpr hu
  have hw' := mt hw.2.mpr hu
  have he : v.2 = u.2 ∨ w.2 = u.2 ∨ v.2 = w.2 := by omega
  exact he.imp (Prod.ext hv.1.symm) (Or.imp (Prod.ext hw.1.symm)
    (Prod.ext (hv.1.symm.trans hw.1)))

theorem thin (P : Tag → Set ℕ)
    (had : ∀ a b c, a ≠ b → a ≠ c → b ≠ c → (P a ∩ P b ∩ P c).Finite) :
    IsMThinFinitary (finitaryGroupCoarse carrier) 2 (sheets P) := by
  classical
  apply two_of_pair
  intro f g
  obtain ⟨B₁, D₁, hb₁, hd₁, hf⟩ := bounds f
  obtain ⟨B₂, D₂, hb₂, hd₂, hg⟩ := bounds g
  let B := B₁ ∪ B₂
  have hb : B.Finite := hb₁.union hb₂
  let J (a b c : Tag) := {n | a ≠ b ∧ a ≠ c ∧ b ≠ c ∧ n ∈ P a ∩ P b ∩ P c}
  have hj (a b c : Tag) : (J a b c).Finite := by
    by_cases h : a ≠ b ∧ a ≠ c ∧ b ≠ c
    · exact (had _ _ _ h.1 h.2.1 h.2.2).subset fun _ e => e.2.2.2
    exact finite_empty.subset fun _ e => (h ⟨e.1, e.2.1, e.2.2.1⟩).elim
  let D := D₁ ∪ D₂ ∪ (⋃ a ∈ B, ⋃ b ∈ B, ⋃ c ∈ B, J a b c) ×ˢ (univ : Set (Fin 3))
  have hd : D.Finite := (hd₁.union hd₂).union ((hb.biUnion fun a _ => hb.biUnion fun b _ =>
    hb.biUnion fun c _ => hj a b c).prod finite_univ)
  have hfin := (hb.prod hd).image (fun t => node t.1 t.2)
  refine hfin.eventually_cofinite_notMem.mono ?_
  rintro x hx ⟨a, u, hu, rfl⟩ ⟨b, v, hv, hfv⟩ ⟨c, w, hw, hgw⟩
  obtain ⟨ht, hr, hm⟩ := hf a b u v hfv
  obtain ⟨ht', hr', hm'⟩ := hg a c u w hgw
  rw [hfv, hgw]
  by_cases ha : a ∈ B
  · have hu' : u ∉ D := fun e => hx ⟨(a, u), ⟨ha, e⟩, rfl⟩
    have euv : u = v := by_contra fun e => hu' (Or.inl (Or.inl (hr e)))
    have euw : u = w := by_contra fun e => hu' (Or.inl (Or.inr (hr' e)))
    subst v w
    by_cases hab : a = b
    · exact Or.inl (by rw [hab])
    by_cases hac : a = c
    · exact Or.inr (Or.inl (by rw [hac]))
    by_cases hbc : b = c
    · exact Or.inr (Or.inr (by rw [hbc]))
    have hb' : b ∈ B := Or.inl (ht hab).2
    have hc : c ∈ B := Or.inr (ht' hac).2
    exact (hu' (Or.inr ⟨mem_iUnion₂.mpr ⟨a, ha, mem_iUnion₂.mpr ⟨b, hb',
      mem_iUnion₂.mpr ⟨c, hc, hab, hac, hbc, ⟨hu, hv⟩, hw⟩⟩⟩, mem_univ _⟩)).elim
  · have eab : a = b := by_contra fun e => ha (Or.inl (ht e).1)
    have eac : a = c := by_contra fun e => ha (Or.inr (ht' e).1)
    have euv : block a u = block a v := by_contra fun e => ha (Or.inl (hm e))
    have euw : block a u = block a w := by_contra fun e => ha (Or.inr (hm' e))
    subst b c
    rcases small_block euv euw with e | e | e <;> simp [e]

end

end TopologyByExample.OpenProblems.Resolved.ThinTransfer
