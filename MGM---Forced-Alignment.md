1.  [IUB Libraries - AMP (Audiovisual Metadata Platform)](index.html)
2.  [AMP: Audiovisual Metadata Platform](Home)
3.  [Documentation](Documentation)
4.  [Archived Pages](Archived-Pages)
5.  [Phase 2 MGM Evaluations](Phase-2-MGM-Evaluations)

# [ IUB Libraries - AMP (Audiovisual Metadata Platform) : MGM - Forced Alignment ]<a id='title-text'></a> <a id='title-heading .pagetitle'></a>

on Apr 02, 2021

-   [Category description and use
    cases](#MGMForcedAlignment-Categorydescriptionandusecases)
-   [Output standard](#MGMForcedAlignment-Outputstandard)
-   [Recommended tool(s)](#MGMForcedAlignment-Recommendedtool(s))
    -   [Gentle](#MGMForcedAlignment-Gentle)
-   [Other evaluated tools](#MGMForcedAlignment-Otherevaluatedtools)
    -   [Tool Name](#MGMForcedAlignment-ToolName)
-   [Evaluation summary](#MGMForcedAlignment-Evaluationsummary)

# Category description and use cases <a id='MGMForcedAlignment-Categorydescriptionandusecases'></a>

### Workflow example: <a id='MGMForcedAlignment-Workflowexample:'></a>

Speech-to-Text \> Transcript Editor \> Forced Aligner

# Output standard <a id='MGMForcedAlignment-Outputstandard'></a>

**Summary:** 

### JSON Schema <a id='MGMForcedAlignment-JSONSchema'></a>

**Schema**[[ ]{.expand-control-icon .icon}[Expand
source]{.expand-control-text}]{.collapse-source .expand-control
style="display:none;"}[]{.collapse-spinner-wrapper}

``` {.syntaxhighlighter-pre syntaxhighlighter-params="brush: js; gutter: false; theme: Confluence; collapse: true" theme="Confluence"}
{
 
}
```

### Sample output <a id='MGMForcedAlignment-Sampleoutput'></a>

**Sample Output**[[ ]{.expand-control-icon .icon}[Expand
source]{.expand-control-text}]{.collapse-source .expand-control
style="display:none;"}[]{.collapse-spinner-wrapper}

``` {.syntaxhighlighter-pre syntaxhighlighter-params="brush: js; gutter: false; theme: Confluence; collapse: true" theme="Confluence"}
{

}
```

\

# Recommended tool(s) <a id='MGMForcedAlignment-Recommendedtool(s)'></a>

## Gentle <a id='MGMForcedAlignment-Gentle'></a>

**Official documentation:**
[Gentle](https://github.com/lowerquality/gentle){.external-link
rel="nofollow"} on Github

**Language:** REST API or Python on command line

**Description: **

**Cost:**  Free (open source)

**Social impact:** 

**Notes:** 

### Installation & requirements <a id='MGMForcedAlignment-Installation&requirements'></a>

Two options for installation:

1.  Install Docker image to run webserver, then use API
2.  Download source code and run bash installation script, then use as a
    command line python program

### Parameters <a id='MGMForcedAlignment-Parameters'></a>

[Input
formats]{style="font-size: 16.0px;font-weight: bold;letter-spacing: -0.006em;"}

Audio (mp3, wav, possibly other formats) and transcript (plain text).

### Example Usage <a id='MGMForcedAlignment-ExampleUsage'></a>

**\<tool name\> Example**

``` {.syntaxhighlighter-pre syntaxhighlighter-params="brush: py; gutter: false; theme: Confluence" theme="Confluence"}
curl -F "audio=@audio.mp3" -F "transcript=@words.txt" "http://localhost:8765/transcriptions?async=false"# ORpython3 align.py audio.mp3 words.txt
```

### Example Output <a id='MGMForcedAlignment-ExampleOutput'></a>

**Gentle Output**

``` {.syntaxhighlighter-pre syntaxhighlighter-params="brush: js; gutter: false; theme: Confluence" theme="Confluence"}
{
"transcript": "Now, let me looking at the Congress, uh, as one of the institutions in trouble, uh, to some degree, not the same degree as others, perhaps, but still part of the whole mail.",
"words": [
    {
        "alignedWord": "now",
        "case": "success",
        "end": 38.29,
        "endOffset": 3,
        "phones": [
            {
                "duration": 0.12,
                "phone": "n_B"
            },
            {
                "duration": 0.01,
                "phone": "aw_E"
            }
        ],
        "start": 38.16,
        "startOffset": 0,
        "word": "Now"
    },
    {
        "alignedWord": "let",
        "case": "success",
        "end": 38.65,
        "endOffset": 8,
        "phones": [
            {
                "duration": 0.05,
                "phone": "l_B"
            },

    ...

]
}
```

# Other evaluated tools <a id='MGMForcedAlignment-Otherevaluatedtools'></a>

## Tool Name <a id='MGMForcedAlignment-ToolName'></a>

**Official documentation:** \<link\>

**Language:** 

**Description: **

**Cost:** \<\$ OR Free (open source)\>

**Social impact:** 

**Notes:** 

### Installation & requirements <a id='MGMForcedAlignment-Installation&requirements.1'></a>

\

### Parameters <a id='MGMForcedAlignment-Parameters.1'></a>

\

### Input formats <a id='MGMForcedAlignment-Inputformats'></a>

\

### Example Usage <a id='MGMForcedAlignment-ExampleUsage.1'></a>

**\<tool name\> Example**

``` {.syntaxhighlighter-pre syntaxhighlighter-params="brush: py; gutter: false; theme: Confluence" theme="Confluence"}
```

### Example Output <a id='MGMForcedAlignment-ExampleOutput.1'></a>

**\<tool name\> Output**

``` {.syntaxhighlighter-pre syntaxhighlighter-params="brush: java; gutter: false; theme: Confluence" theme="Confluence"}
```

# Evaluation summary <a id='MGMForcedAlignment-Evaluationsummary'></a>

\

## Attachments: <a id='attachments .pageSectionTitle'></a>

![](images/icons/bullet_blue.gif)
[segmentation-workflow.png](attachments/683706428/683707228.png)
(image/png)\

Document generated by Confluence on Feb 25, 2025 10:39

[Atlassian]
