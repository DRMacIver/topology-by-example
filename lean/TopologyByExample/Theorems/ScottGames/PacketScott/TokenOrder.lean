/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.PacketScott.TokenBlocks

/-!
# Directed completeness via a cofinal part of least rank

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology
open Cardinal hiding univ

namespace TopologyByExample.PacketScott

variable {R : Type} [LinearOrder R] {G : Grid R}

namespace X

theorem hmono {x y : X G} (h : x ≤ y) : x.ht ≤ y.ht := (compare h).1

theorem ranti {x y : X G} (h : x ≤ y) : y.rk ≤ x.rk := (compare h).2

theorem le_iff {x y : X G} : x ≤ y ↔ y.E ⊆ x.E := Iff.rfl

end X

/-- Suprema computed by intersection, with the required height property. -/
def Exact (D : Set (X G)) (x : X G) :=
  (∀ z, z ∈ x.E ↔ ∀ y ∈ D, z ∈ y.E) ∧ ∀ s < x.ht, ∃ y ∈ D, s < y.ht

theorem Exact.lub {D : Set (X G)} {x : X G} (h : Exact D x) : IsLUB D x :=
  ⟨fun y hy _ hz ↦ (h.1 _).mp hz y hy,
    fun _ ht _ hz ↦ (h.1 _).mpr fun _ hy ↦ ht hy hz⟩

theorem label_above {s : ℚ} {a : R} {E : Board R} {y : X G} (hs : Strict G s E)
    (hb : Below E a) (h : label hs hb ≤ y) (ha : y.rk = a) :
    ∃ F, Strict G s F ∧ Below F a ∧ y.E = labeled s a F := by
  rcases y with ⟨t, b, F, hv⟩
  change F ⊆ labeled s a E at h
  change b = a at ha
  subst a
  cases hv with
  | label hF h' =>
    rcases full_labeled (label_full.mono h) with ⟨he, _⟩ | he
    · have ht : t = s := congrArg Prod.fst he
      subst t
      exact ⟨_, hF, h', rfl⟩
    exact (lt_irrefl _ (hb _ _ he)).elim
  | link C m h' =>
    rcases full_labeled ((C.mem_part le_rfl).mono h) with ⟨he, _⟩ | he
    · exact ((tag_pos C.bits m).ne' (congrArg Prod.snd he)).elim
    exact (lt_irrefl _ (hb _ _ he)).elim

theorem Block.above (B : Block G) (hv : Valid G B.ht B.rk B.last) {n : ℕ}
    {y : X G} (h : B.link hv n ≤ y) (ha : y.rk = B.a) :
    ∃ m, y = B.link hv m := by
  rcases y with ⟨t, b, F, hy⟩
  change F ⊆ B.part n at h
  change b = B.a at ha
  cases hy with
  | label _ _ =>
    rcases B.full_part (label_full.mono h) with he | ⟨i, _, he, _⟩
    · exact (ne_of_lt (B.bd n _ _ he) ha).elim
    exact ((tag_pos B.bits i).ne' (congrArg Prod.snd he.symm)).elim
  | link C m h' =>
    exact ⟨m, X.extE (congrFun (B.same ha (B.agree ha h)) m)⟩

theorem Block.link_mono (B : Block G) (hv : Valid G B.ht B.rk B.last) :
    Monotone (B.link hv) := fun _ _ h ↦ B.mono h

theorem Block.exact (B : Block G) (hv : Valid G B.ht B.rk B.last) :
    Exact (range (B.link hv)) ⟨B.ht, B.rk, B.last, hv⟩ := by
  refine ⟨fun z ↦ ?_, fun s hs ↦ ?_⟩
  · simp only [forall_mem_range, link]
    exact (B.end_iff z).symm
  obtain ⟨n, hn⟩ := B.tends _ hs
  exact ⟨_, mem_range_self n, hn⟩

variable {D : Set (X G)}

private theorem sup_labels {s : ℚ} {a : R} {E : Board R}
    (hs : Strict G s E) (hb : Below E a) (hd : DirectedOn (· ≤ ·) D)
    (hx : label hs hb ∈ D) (ha : ∀ y ∈ D, a ≤ y.rk) : ∃ x, Exact D x := by
  let x : D := ⟨label hs hb, hx⟩
  have he (i : D) : ∃ F, Strict G s F ∧ Below F a ∧ (x ≤ i → i.val.E = labeled s a F) := by
    by_cases hi : x ≤ i
    · obtain ⟨F, hF, haF, hf⟩ := label_above hs hb (y := i.val) hi
        (le_antisymm (X.ranti hi) (ha _ i.property))
      exact ⟨F, hF, haF, fun _ ↦ hf⟩
    exact ⟨E, hs, hb, fun h ↦ (hi h).elim⟩
  choose p hp _ hE using he
  let : Nonempty D := ⟨x⟩
  let := hd.isDirectedOrder
  let f := Ultrafilter.of (atTop : Filter D)
  have hlarge (i : D) : ∀ᶠ j in (f : Filter D), i ≤ j :=
    (eventually_ge_atTop i).filter_mono (Ultrafilter.of_le _)
  have hbelow : Below (limSet f p) a := by
    intro c b hc
    apply hb c b
    intro k
    have hm : ∀ᶠ i in (f : Filter D), (c, b, k) ∈ p i := hc k
    obtain ⟨i, hi, hx⟩ := (hm.and (hlarge x)).exists
    have hy : (c, b, k) ∈ i.val.E := by rw [hE _ hx]; exact Or.inr hi
    rcases X.le_iff.mp (show label hs hb ≤ i.val from hx) hy with ⟨e, _⟩ | h
    · exact ((hp i).1 _ hi).ne (congrArg Prod.fst e.symm) |>.elim
    exact h
  refine ⟨label (strict_lim f p hp) hbelow, fun z ↦ ⟨?_, ?_⟩, fun _ ht ↦ ⟨_, hx, ht⟩⟩
  · intro hz y hy
    have hl : ∀ᶠ i in (f : Filter D), z ∈ labeled s a (p i) := by
      rcases hz with h | h
      · exact Eventually.of_forall fun _ ↦ Or.inl h
      exact (show ∀ᶠ i in (f : Filter D), z ∈ p i from h).mono fun _ h ↦ Or.inr h
    obtain ⟨i, ⟨hxi, hyi⟩, hi⟩ := (((hlarge x).and (hlarge ⟨y, hy⟩)).and hl).exists
    exact (X.le_iff.mp (show y ≤ i.val from hyi)) (hE i hxi ▸ hi)
  intro hz
  by_cases e : z ∈ stamp (s, 0) a
  · exact Or.inl e
  refine Or.inr ((hlarge x).mono ?_)
  intro i hi
  have hm := hz i i.property
  rw [hE i hi] at hm
  exact Or.resolve_left hm e

private theorem sup_block (B : Block G) (hv : Valid G B.ht B.rk B.last)
    (n : ℕ) (hd : DirectedOn (· ≤ ·) D) (hx : B.link hv n ∈ D)
    (ha : ∀ y ∈ D, B.a ≤ y.rk) : ∃ x, Exact D x := by
  by_cases h : ∃ x ∈ D, ∀ y ∈ D, y ≤ x
  · obtain ⟨x, hx, h⟩ := h
    exact ⟨x, fun z ↦ ⟨fun hz y hy ↦ (h y hy) hz, fun hz ↦ hz x hx⟩,
      fun _ hs ↦ ⟨_, hx, hs⟩⟩
  push Not at h
  have hup (y : X G) (hy : y ∈ D) (hle : B.link hv n ≤ y) : ∃ m, y = B.link hv m :=
    B.above hv hle (le_antisymm (X.ranti hle) (ha y hy))
  have hco (k : ℕ) : ∃ y ∈ D, B.link hv n ≤ y ∧ B.link hv k ≤ y := by
    induction k with
    | zero => exact ⟨_, hx, le_rfl, B.link_mono hv (Nat.zero_le _)⟩
    | succ k ih =>
      obtain ⟨y, hy, hn, hk⟩ := ih
      obtain ⟨z, hz, hnz⟩ := h y hy
      obtain ⟨w, hw, hyw, hzw⟩ := hd _ hy _ hz
      obtain ⟨m, rfl⟩ := hup _ hw (hn.trans hyw)
      refine ⟨_, hw, hn.trans hyw, B.link_mono hv (Nat.lt_of_not_ge ?_)⟩
      intro hmk
      exact hnz (hzw.trans ((B.link_mono hv hmk).trans hk))
  refine ⟨⟨B.ht, B.rk, B.last, hv⟩, fun z ↦ ?_, fun s hs ↦ ?_⟩
  · change z ∈ B.last ↔ _
    rw [← B.end_iff]
    constructor
    · intro hz y hy
      obtain ⟨w, hw, hn, hyw⟩ := hd _ hx _ hy
      obtain ⟨m, rfl⟩ := hup _ hw hn
      exact hyw (hz m)
    intro hz k
    obtain ⟨y, hy, _, hk⟩ := hco k
    exact hk (hz _ hy)
  obtain ⟨k, hk⟩ := B.tends s hs
  obtain ⟨y, hy, _, hky⟩ := hco k
  exact ⟨_, hy, hk.trans_le (X.hmono hky)⟩

theorem complete (hn : D.Nonempty) (hd : DirectedOn (· ≤ ·) D) : ∃ x, Exact D x := by
  obtain ⟨_, ⟨x, hx, rfl⟩, hm⟩ := G.wf.has_min _ (hn.image X.rk)
  have ha : ∀ y ∈ D, x.rk ≤ y.rk := fun y hy ↦ le_of_not_gt (hm _ (mem_image_of_mem _ hy))
  rcases x with ⟨s, a, E, hv⟩
  cases hv with
  | label hs hb => exact sup_labels hs hb hd hx ha
  | link B n h => exact sup_block B h n hd hx ha

end TopologyByExample.PacketScott
