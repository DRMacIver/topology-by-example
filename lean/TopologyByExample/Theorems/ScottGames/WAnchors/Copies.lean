/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.WAnchors.Coding

/-!
# Compact families of labels with prescribed answers

For each certified profile use two different ranks. Along an ultrafilter
of labels with varying ranks the new tokens disappear. With fixed rank
the certificate is constant. The two kinds of certificate need not
describe complementary conditions on the underlying profile.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.WAnchors

open PacketScott

-- This class expresses a set-theoretic hypothesis. The positive
-- theorem under MA(ℵ₁) precludes an unconditional instance.
set_option linter.concreteInstances false

variable [Resources]

open scoped Classical in
/-- Record the cutoff and the chosen copy in the last coordinate. -/
def assigned (u : Datum) (p : Prop) : Level :=
  address u.stage ⊥ (Encodable.encode (u.witness, u.cut, decide p))

theorem assigned_eq {u v : Datum} {p q : Prop} (h : assigned u p = assigned v q) :
    u.stage = v.stage ∧ u.witness = v.witness ∧ u.cut = v.cut ∧ (p ↔ q) := by
  classical
  obtain ⟨ha, _, he⟩ := address_eq h
  obtain ⟨hb, he'⟩ := Prod.mk.inj (Encodable.encode_injective he)
  obtain ⟨hk, hp⟩ := Prod.mk.inj he'
  exact ⟨ha, hb, hk, by simpa using hp⟩

theorem higher (u : Datum) (p : Prop) : Below u.val (assigned u p) :=
  fun c a ha ↦ Prod.Lex.lt_iff.mpr (Or.inl (u.prev (c, a, 0, 0) (ha _)))

/-- The selected copy at height zero. -/
def copy (u : Datum) (p : Prop) : Space := label u.property.1 (higher u p)

theorem copy_le {u v : Datum} {p q : Prop} (h : copy u p ≤ copy v q) :
    u.cut = v.cut ∧ (p ↔ q) := by
  have he : ((0, 0), assigned v q, (0, 0)) ∈ (copy u p).E :=
    h (Or.inl ⟨rfl, rfl⟩)
  have ht : ((0, 0), assigned v q, (0, 0)) ∉ u.val := fun ha ↦
    (lt_irrefl (0 : ℚ)) (u.property.1.1 _ ha)
  exact (assigned_eq (Or.resolve_right he ht).2.symm).2.2

theorem above_mem (u : Datum) (p : Prop) (n : ℕ) (a : Entry Level) :
    (cell n, a) ∈ (copy u p).E ↔ (cell n, a) ∈ u.val := by
  refine ⟨fun h ↦ Or.resolve_left h ?_, fun h ↦ Or.inr h⟩
  exact fun he ↦ (q_pos n).ne' (congrArg Prod.fst he.1)

/-- Tests whose truth is determined by the index alone. -/
def ByCut (D : Datum → Prop) := ∀ u v : Datum, u.cut = v.cut → (D u ↔ D v)

/-- Choose a copy according to the answer to the test. -/
def family (D : Datum → Prop) : Set Space := range fun u ↦ copy u (D u)

private theorem limit_data {D : Datum → Prop} (hd : ByCut D)
    (f : Ultrafilter Space) (u : Space → Datum) :
    ∃ v : Datum, v.val = limSet f (Datum.val ∘ u) ∧
      ∀ a, (∀ᶠ x in (f : Filter Space), assigned (u x) (D (u x)) = a) → assigned v (D v) = a := by
  let E := limSet f (Datum.val ∘ u)
  have he : Good E :=
    ⟨strict_lim f (Datum.val ∘ u) (fun x ↦ (u x).property.1),
      clean_limit f (Datum.val ∘ u) (fun x ↦ (u x).property.2.1),
      fun _ h ↦ Eventually.of_forall fun x ↦ (u x).property.2.2 h⟩
  let a x := assigned (u x) (D (u x))
  by_cases h : ∃ b, ∀ᶠ x in (f : Filter Space), a x = b
  · obtain ⟨b, hb⟩ := h
    obtain ⟨z, hz⟩ := hb.exists
    have hm : ∀ᶠ x in (f : Filter Space), (u x).stage = (u z).stage ∧
        (u x).witness = (u z).witness ∧ (u x).cut = (u z).cut := by
      filter_upwards [hb] with x hx
      obtain ⟨ha, he, hk, _⟩ := assigned_eq (hx.trans hz.symm)
      exact ⟨ha, he, hk⟩
    have hp : earlier E (u z).stage := by
      intro t ht
      obtain ⟨x, ⟨ha, _⟩, hx⟩ := (hm.and
        (show ∀ᶠ x in (f : Filter Space), t ∈ (u x).val from ht)).exists
      exact ((u x).prev t hx).trans_eq ha
    have hc : Describes (u z).cut (u z).witness E := by
      apply describes_lim
      filter_upwards [hm] with x hx
      rw [← hx.2.2, ← hx.2.1]
      exact (u x).cert
    let v : Datum := ⟨E, he, (u z).stage, (u z).witness, (u z).cut, hp, hc⟩
    refine ⟨v, rfl, fun c hc ↦ ?_⟩
    have eq : D v = D (u z) := propext (hd _ _ rfl)
    rw [eq]
    obtain ⟨x, h₁, h₂⟩ := (hb.and hc).exists
    exact hz.trans (h₁.symm.trans h₂)
  exact ⟨dataOf he, rfl, fun b hb ↦ (h ⟨b, hb⟩).elim⟩

theorem compact_family {D : Datum → Prop} (hd : ByCut D) : IsCompact (family D) := by
  classical
  apply isCompact_iff_ultrafilter_le_nhds'.mpr
  intro f hf
  have he : ∀ᶠ x in (f : Filter Space), x ∈ family D := hf
  have pick (x : Space) : ∃ u : Datum, x ∈ family D → x = copy u (D u) := by
    by_cases hx : x ∈ family D
    · obtain ⟨u, rfl⟩ := hx
      exact ⟨u, fun _ ↦ rfl⟩
    exact ⟨Classical.arbitrary _, fun h ↦ (hx h).elim⟩
  choose u hu using pick
  obtain ⟨v, hv, ha⟩ := limit_data hd f u
  refine ⟨copy v (D v), mem_range_self v, converges (p := id) (f := (f : Filter Space)) ?_ ?_⟩
  · intro t ht
    exact he.mono fun x h ↦ by change t < x.ht; rw [hu x h]; exact ht
  intro z hz
  have hm : ∀ᶠ x in (f : Filter Space), z ∉ (u x).val :=
    Ultrafilter.eventually_not.mpr fun h ↦ hz (Or.inr (hv.symm ▸ h))
  apply Ultrafilter.eventually_not.mpr
  intro h
  have hs : ∀ᶠ x in (f : Filter Space), z ∈ stamp (0, 0) (assigned (u x) (D (u x))) := by
    filter_upwards [he, hm, h] with x hx hn hmem
    change z ∈ x.E at hmem
    rw [hu x hx] at hmem
    exact Or.resolve_right hmem hn
  exact hz (Or.inl ⟨hs.exists.choose_spec.1, (ha _ (hs.mono fun _ h ↦ h.2.symm)).symm⟩)

theorem trace {D : Datum → Prop} (hd : ByCut D) (u : Datum) :
    (∃ x ∈ family D, SpecLE x (copy u True)) ↔ D u := by
  constructor
  · rintro ⟨_, ⟨v, rfl⟩, hle⟩
    obtain ⟨hk, he⟩ := copy_le (spec_iff.mp hle)
    exact (hd v u hk).mp (he.mpr trivial)
  intro hu
  exact ⟨copy u (D u), mem_range_self u,
    spec_iff.mpr (show copy u (D u) ≤ copy u True by rw [propext (iff_true_intro hu)])⟩

end TopologyByExample.WAnchors
