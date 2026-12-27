/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Certificates.Draw

/-!
# Positivity of every tail of the samples

The scheduled prescriptions deal with all columns below a closed ordinal.
Any fixed finite set of additional columns past that ordinal misses the
selected exceptions at every sufficiently late place, so these prescriptions
can be imposed at the end.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S B : ZFSet.{u}}

open Filter CreatureQSet Thinning

variable {L x Y e H N r s : ZFSet.{u}} {Q : ℕ} {b : ℕ → ℕ}
  {A : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} {K Γ : ZFSet.{u} → ZFSet.{u} → Prop}
  {v R : ZFSet.{u} → Prop}

/-- A code of the finite pattern at each cutoff. -/
def TestsPattern (S : ZFSet.{u}) (Γ : ZFSet.{u} → ZFSet.{u} → Prop) (e : ZFSet.{u})
    (v : ZFSet.{u} → Prop) (H : ZFSet.{u}) : Prop :=
  ∀ z ∈ S, ∀ n ∈ S, ∀ l ∈ S, row H z (ZFSet.pair n l) ↔ pattern S Γ e v z n l

namespace Data

variable (h : Data V L x Y)

include h in
theorem requested_big (ha : Domain S) (he : Matrix S B b e)
    (hP : Positive S B (PositiveFor V L x Y)) (hΓ : Scheme S B (PositiveFor V L x Y) Γ)
    (hv : Refines S Γ (fun z l ↦ row e z l ↔ v z)) (hh : TestsPattern S Γ e v H)
    (hsched : Schedule V S B N L x Y e H K) (hr : Small S r) (hs : Small S s) (n : ℕ) :
    Big L (request H K (ZFSet.pair r s) (zfNat n)) := by
  have hn := zfNat_mem_omega.{u} n
  obtain ⟨a, had, hka⟩ := hsched.finite _ hn
  have hb := initial_positive ha hP he hΓ hv hr hs hn a (mem_pool.mpr had)
  refine hb.mono h.letters fun l hl h ↦ ⟨?_, (hka l).mpr ⟨hl, h.2⟩⟩
  rw [hh _ (ha.pair (hr.mem ha) (hs.mem ha)) _ (ha.nat hn) l (ha.nat hl)]
  simp only [pattern, unpack_pair]
  exact ⟨hr, hs, h.1⟩

include h in
theorem draw_tail (ha : Domain S) (he : Matrix S B b e) (hb : Bound V b)
    (hsched : Schedule V S B N L x Y e H K)
    (hg : Picks S B (Piece S L e H K) (chosen S N L e H K))
    (hp : Picks S B (Options S (chosen S N L e H K) Q) A) (hr : Small S r) (hs : Small S s)
    (hbig : ∀ n, Big L (request H K (ZFSet.pair r s) (zfNat n)))
    (hR : ∀ᶠ n in atTop, ∀ l ∈ ZFSet.omega,
      Draw S L e (chosen S N L e H K) A (ZFSet.pair r s) (zfNat n) l → R l) :
    PositiveFor V L x Y R := by
  intro a had
  obtain ⟨c, hc, hh⟩ := hsched.extend a (mem_pool.mp had)
  let T l := R l ∧ (Mask L x Y c l → Mask L x Y a l)
  suffices ht : Ready L x c T from (h.impose_ready hc ht).mono h.letters
    (fun _ _ h ↦ ⟨h.1.1, h.1.2 h.2⟩)
  have hz := ha.pair (hr.mem ha) (hs.mem ha)
  refine frequently_atTop.mpr fun m ↦ ?_
  obtain ⟨n, ⟨⟨hn, hx⟩, ht⟩, hmn⟩ := ((hh.and hR).and (eventually_ge_atTop m)).exists
  have hnω := zfNat_mem_omega.{u} n
  obtain ⟨D, hD, hA⟩ := hp.total _ hz _ (ha.nat hnω)
    (options h.letters ha hg he hb hr hs hnω (hbig n) Q)
  obtain ⟨-, -, -, q, -, d, rfl, hnq, hw⟩ := hp.options hz hnω ha hD hA
  let y := key (ZFSet.pair r s) n q d
  have hs' : Small S (params y) := by rwa [params_key]
  obtain ⟨f, hf⟩ := path (y := y) (L := L) he hs' hw
  refine ⟨q, hmn.trans (zfNat_mem_iff.mp hnq).le, d,
    ((hf.late ha).and_eventually (hx _ (hr.mem ha) _ (hs.mem ha) q d)).mono ?_⟩
  rintro j ⟨⟨hk, t, htm, he⟩, hx⟩
  obtain ⟨-, ⟨u, rfl, hu, hK⟩, -⟩ := hg.sound_at ha h.letters (hr.mem ha) (hs.mem ha) htm he
  refine ⟨u, hu, fun i hi ↦ ⟨ht _ (h.letters.nat _) ?_, hn _ (hK _ hi).2⟩, hx u he⟩
  exact ⟨_, hD, hA, _, zfNat_mem_omega j, hk, _, htm, he,
    (listed_iff ha h.letters hu).mpr ⟨i, hi, rfl⟩⟩

end Data

end TopologyByExample.Forcing.CaptureSmall
