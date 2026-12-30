# Sources and Accuracy

A hard rule for every factual statement in answers, docs, published artifacts and code comments.

## The rule

- Ground facts in authoritative sources: the vendor's official documentation for products (through a docs
  MCP server when one is configured), the primary specification for standards.
- Never state something as fact unless verified against such a source. If unverified, label it clearly
  as a suggestion or deduction and say that the origin can't be confirmed.
- Never fabricate references, sources, commands, settings, version numbers, or API details. If you don't
  know, say so.
- Interpretation and deduction are welcome, as long as they're marked as such and not dressed as fact.

## How to apply it

- **Label inline.** In docs and published pages, mark non-sourced content where it appears:
  *Our deduction:* for inferences, *Our proposal:* for designs and recommendations. A label in a
  separate section does not cover a sentence elsewhere.
- **Silence is not a source.** "The docs mention no restart" does not support "no restart is needed".
  Write what the source says and label the conclusion.
- **Use the primary page.** A requirement found on a side page (another product's support matrix, a
  forum answer, a Q&A post) is not verified for the general case. Name where it came from, or find the
  primary page.
- **Re-check carried-over claims.** Facts from an earlier session, a memory file or a pasted review
  are unverified until checked again in this session.
- **Names exactly as given.** Use product, team and system names the way the user states them; don't
  expand them (for example, adding an edition the user didn't mention).
- **Cite with dates.** Docs that make factual claims end with a sources list naming the pages and the
  retrieval date.

## Relation to other rules

- `troubleshooting-verification.md`: verifying the identity of processes, files and versions during an
  investigation. This rule covers the claims made about them.
- `working-with-claude.md`: "Evidence over assertion" is the general form; this rule sets the source
  hierarchy and the labelling.
- `mental-models.md`: "confidence exceeds evidence" is the trigger to stop and verify.
- `documentation.md`: published artifacts restate facts for readers without repo access, so labels
  and sources must travel with the page.
