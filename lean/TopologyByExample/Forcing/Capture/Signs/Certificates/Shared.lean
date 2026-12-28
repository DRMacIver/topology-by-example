/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Base.Arrays
public import TopologyByExample.Forcing.Capture.Signs.Polynomials.Big
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Powerset

/-!
# Agreement on the first columns of an array

One finite colouring records the initial segment of the array for a fixed
parameter. Restricting a certificate to a largest class of this colouring
costs one step on the root scale.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S B : ZFSet.{u}}

open Filter CreatureQSet

variable {L e s z i t l l' : ZFSet.{u}} {q d j : ℕ} {b : ℕ → ℕ} {R : ZFSet.{u} → Prop}

/-- A letter appearing in an active position. -/
def ListedAt (S L i t l : ZFSet.{u}) : Prop :=
  ∃ E ∈ S, ∃ H ∈ S, ∃ U ∈ S, ∃ C ∈ S, t = Ticket.bundle E H U C ∧
    ∃ r ∈ C, ∃ A ∈ H, ZFSet.pair r A ∈ U ∧ ZFSet.pair (ZFSet.pair i A) l ∈ L

omit [TransitiveModel V] in
theorem listed_iff (ha : Domain S) (hL : Letters V L) {u : Ticket q j} (hu : u.Valid d) :
    ListedAt S L (zfNat j) u.encode l ↔ ∃ r ∈ u.live, l = letter L j (u.row r) := by
  constructor
  · rintro ⟨E, _, H, _, U, _, C, _, he, r, hr, A, _, hv, hl⟩
    simp only [Ticket.encode, Ticket.bundle, ZFSet.pair_inj] at he
    obtain ⟨rfl, rfl, rfl, rfl⟩ := he
    obtain ⟨n, hn, rfl⟩ := mem_pack.mp hr
    obtain rfl := u.pair_graph_iff.mp hv
    exact ⟨_, hn, (apply_eq_of_mem (isFunction_of_isFunc hL.inj.1) hl).symm⟩
  · rintro ⟨r, hr, rfl⟩
    exact ⟨_, pack_mem ha (s := u.exc) (fun i _ ↦ ha.nat (pos_omega i)), _, u.group_mem ha,
      _, u.graph_mem ha, _, pack_mem ha (s := u.live) (fun i _ ↦ ha.nat (pos_omega i)), rfl,
      _, mem_pack_of_mem pos hr, _, u.mem_group_iff.mpr (hu.good.mem r),
      u.pair_graph_iff.mpr rfl, hL.pair _⟩

/-- Two letters give the same answers on the first `i` coordinates at `z`. -/
def Share (e z i l l' : ZFSet.{u}) : Prop :=
  ∀ k ∈ i, ∀ p ∈ ZFSet.omega, entry e z l k p ↔ entry e z l' k p

/-- All active letters in a ticket share these initial answers. -/
def UniformAt (S L e s i t : ZFSet.{u}) : Prop :=
  ∀ z ∈ s, ∀ l ∈ ZFSet.omega, ∀ l' ∈ ZFSet.omega, ListedAt S L i t l →
    ListedAt S L i t l' → Share e z i l l'

/-- Finite initial answer profiles, allowing undefined answers. -/
abbrev Colours (b : ℕ → ℕ) (j : ℕ) := (k : Fin j) → Set (Fin (b k.val))

/-- The initial answer profile at one input. -/
def colour (e z : ZFSet.{u}) (b : ℕ → ℕ) (j : ℕ) (l : ZFSet.{u}) : Colours b j :=
  fun k ↦ {p | entry e z l (pos k) (pos p)}

theorem colours_card (b : ℕ → ℕ) (j : ℕ) :
    Fintype.card (Colours b j) = ∏ i ∈ Finset.range j, 2 ^ b i := by
  unfold Colours
  rw [Fintype.card_pi, ← Fin.prod_univ_eq_prod_range]
  simp

theorem share_of_colour (he : Matrix S B b e) (hz : z ∈ S)
    (hl : l ∈ ZFSet.omega) (hl' : l' ∈ ZFSet.omega)
    (hc : colour e z b j l = colour e z b j l') : Share e z (zfNat j) l l' := by
  intro k hk p hp
  obtain ⟨i, rfl⟩ := mem_pos.mp hk
  by_cases h : p ∈ zfNat (b i.val)
  · obtain ⟨a, rfl⟩ := mem_pos.mp h
    exact Set.ext_iff.mp (congrFun hc i) a
  exact iff_of_false (fun hh ↦ h (he.bound _ hz _ hl _ _ hp hh))
    (fun hh ↦ h (he.bound _ hz _ hl' _ _ hp hh))

/-- Select a largest class of a finite colouring. -/
theorem homogeneous {α β : Type*} [Fintype β] {A : Finset α} (ha : A.Nonempty)
    (f : α → β) :
    ∃ C ⊆ A, A.card ≤ C.card * Fintype.card β ∧ ∀ r ∈ C, ∀ s ∈ C, f r = f s := by
  classical
  let g (a : β) := A.filter fun r ↦ f r = a
  obtain ⟨r, -⟩ := ha
  obtain ⟨a, -, hm⟩ := Finset.exists_max_image Finset.univ (fun a ↦ (g a).card)
    ⟨f r, Finset.mem_univ _⟩
  refine ⟨g a, Finset.filter_subset _ _, ?_, fun _ hr _ hs ↦
    (Finset.mem_filter.mp hr).2.trans (Finset.mem_filter.mp hs).2.symm⟩
  calc
    _ = ∑ a, (g a).card := Finset.card_eq_sum_card_fiberwise fun _ _ ↦ Finset.mem_univ _
    _ ≤ ∑ _ : β, (g a).card := Finset.sum_le_sum hm
    _ = _ := by simp [mul_comm]

omit [TransitiveModel V] in
theorem shared_one (hL : Letters V L) (he : Matrix S B b e) (hz : z ∈ S)
    (hc : ∏ i ∈ Finset.range j, 2 ^ b i ≤ Num.C j) (hj : d + 1 ≤ j)
    {u : Ticket q j} (hu : u.Valid d) (hr : u.Keeps L R) :
    ∃ v : Ticket q j, v.Valid (d + 1) ∧ v.Keeps L R ∧
      ∀ r ∈ v.live, ∀ s ∈ v.live,
        Share e z (zfNat j) (letter L j (v.row r)) (letter L j (v.row s)) := by
  obtain ⟨C, hC, hh, hv⟩ := homogeneous hu.good.nonempty
    (fun r ↦ colour e z b j (letter L j (u.row r)))
  rw [colours_card] at hh
  obtain ⟨D, hd⟩ := hu.restrict hj hC (hh.trans
    (Nat.mul_le_mul_left _ (hc.trans (colours_le hj))))
  exact ⟨_, hd, fun r h ↦ hr r (hC h), fun _ hr _ hr' ↦
    share_of_colour he hz (hL.nat _) (hL.nat _) (hv _ hr _ hr')⟩

theorem Share.trans {l'' : ZFSet.{u}} (h : Share e z i l l') (h' : Share e z i l' l'') :
    Share e z i l l'' := fun _ hk _ hp ↦ (h _ hk _ hp).trans (h' _ hk _ hp)

theorem Share.symm (h : Share e z i l l') : Share e z i l' l :=
  fun _ hk _ hp ↦ (h _ hk _ hp).symm

omit [TransitiveModel V] in
/-- A finite set of inputs costs a fixed number of steps. -/
theorem shared (hL : Letters V L) (he : Matrix S B b e) (hs : Small S s) :
    ∃ k : ℕ, ∀ q d j, d + k ≤ j → (∏ i ∈ Finset.range j, 2 ^ b i) ≤ Num.C j →
      ∀ R : ZFSet.{u} → Prop, Has L R q d j →
        ∃ v : Ticket q j, v.Valid (d + k) ∧ v.Keeps L R ∧
          ∀ z ∈ s, ∀ r ∈ v.live, ∀ t ∈ v.live,
            Share e z (zfNat j) (letter L j (v.row r)) (letter L j (v.row t)) := by
  suffices ∀ K : Set ZFSet.{u}, K.Finite → K ⊆ {x | x ∈ S} →
      ∃ k : ℕ, ∀ q d j, d + k ≤ j → (∏ i ∈ Finset.range j, 2 ^ b i) ≤ Num.C j →
      ∀ R : ZFSet.{u} → Prop, Has L R q d j →
        ∃ v : Ticket q j, v.Valid (d + k) ∧ v.Keeps L R ∧
          ∀ z ∈ K, ∀ r ∈ v.live, ∀ t ∈ v.live,
            Share e z (zfNat j) (letter L j (v.row r)) (letter L j (v.row t)) from
    this _ hs.1 (fun _ hx ↦ hs.2 hx)
  intro K hK
  induction K, hK using Set.Finite.induction_on with
  | empty =>
    rintro _
    refine ⟨0, ?_⟩
    rintro q d j _ _ R ⟨u, hu, hr⟩
    exact ⟨u, hu, hr, by simp⟩
  | @insert z K _ _ ih =>
    intro hz
    obtain ⟨k, hk⟩ := ih (fun _ h ↦ hz (.inr h))
    refine ⟨k + 1, ?_⟩
    rintro q d j hj hc R ⟨u, hu, hr⟩
    obtain ⟨v, hv, hvR, he⟩ := shared_one hL he (hz (.inl rfl)) hc (by omega : d + 1 ≤ j)
      hu hr
    obtain ⟨i, hi⟩ := hv.good.nonempty
    let R' l := R l ∧ Share e z (zfNat j) (letter L j (v.row i)) l
    obtain ⟨w, hw, hwR, hh⟩ := hk q (d + 1) j (by omega) hc R'
      ⟨v, hv, fun _ h ↦ ⟨hvR _ h, he _ hi _ h⟩⟩
    rw [show d + 1 + k = d + (k + 1) by omega] at hw
    refine ⟨w, hw, fun _ h ↦ (hwR _ h).1, ?_⟩
    rintro y (rfl | hy) r hr t ht
    · exact (hwR r hr).2.symm.trans (hwR t ht).2
    exact hh y hy r hr t ht

/-- Find recurrent homogeneous tickets of order at least `n`. -/
theorem frequent_shared (hL : Letters V L) (ha : Domain S) (he : Matrix S B b e)
    (hb : Bound V b) (hs : Small S s) (hr : Big L R) (n : ℕ) :
    ∃ q ≥ n, ∃ d, ∃ᶠ j in atTop, ∃ u : Ticket q j, q < j ∧ u.Valid d ∧
      u.Keeps L R ∧ UniformAt S L e s (zfNat j) u.encode := by
  obtain ⟨k, hk⟩ := shared hL he hs
  obtain ⟨q, hq, d, hj⟩ := frequently_atTop.mp hr n
  refine ⟨q, hq, d + k, (hj.and_eventually ((eventually_ge_atTop (d + k)).and
    ((eventually_gt_atTop q).and hb.pow.prod_le))).mono ?_⟩
  rintro j ⟨hj, hdk, hqj, hc⟩
  obtain ⟨u, hu, hr, hh⟩ := hk q d j hdk hc R hj
  refine ⟨u, hqj, hu, hr, fun z hz l _ l' _ hl hl' ↦ ?_⟩
  obtain ⟨r, hr, rfl⟩ := (listed_iff ha hL hu).mp hl
  obtain ⟨t, ht, rfl⟩ := (listed_iff ha hL hu).mp hl'
  exact hh z hz r hr t ht

end TopologyByExample.Forcing.CaptureSmall
